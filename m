From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Wed, 06 Sep 2017 20:36:50 +0000
Message-ID: <6481.c327605593@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-327605593
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe a proper solution for this would be: (1) introduce a one-stop systemd service that creates users' home directories and depends on `fs.target`, (2) make all services which rely on user homes' existence (like `gitolite-init`) dependent on this new service, (3) explicitly stop this new service right after running activation scripts, to ensure it's actually executed.
