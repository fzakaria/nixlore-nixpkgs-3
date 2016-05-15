From: "petronny" <petronny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user not working
Date: Sun, 15 May 2016 09:36:23 +0000
Message-ID: <13022.c219275426@nixpkgs.nixlore.dev>
In-Reply-To: <13022@nixpkgs.nixlore.dev>
References: <13022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13022#issuecomment-219275426
X-GitHub-Login: petronny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is due to a bad service on boot.
After removing all files in `.config/systemd/user/default.target.wants`, `systemctl --user` works again.
