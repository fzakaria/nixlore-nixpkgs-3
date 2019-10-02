From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container private networking not working when hardened profile is enabled
Date: Wed, 02 Oct 2019 17:39:40 +0000
Message-ID: <38676.c537602201@nixpkgs.nixlore.dev>
In-Reply-To: <38676@nixpkgs.nixlore.dev>
References: <38676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38676#issuecomment-537602201
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `boot.kernelModules = [ "veth" ];` seems to fix the issue. I see that at least `start` and `root-login` is working, but am not sure about other things.
