From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build broken on master and 18.03
Date: Tue, 17 Apr 2018 11:01:50 +0000
Message-ID: <39001.c381949306@nixpkgs.nixlore.dev>
In-Reply-To: <39001@nixpkgs.nixlore.dev>
References: <39001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39001#issuecomment-381949306
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with boost in propagatedBuildInputs is that we really only need/want the headers. In any case, hydra should be using `nix`, not `nixUnstable`. I'll fix that.
