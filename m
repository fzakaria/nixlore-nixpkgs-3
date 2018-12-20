From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09 htop incompatible with NixOS 18.03
Date: Thu, 20 Dec 2018 09:21:15 +0000
Message-ID: <49279.c448929247@nixpkgs.nixlore.dev>
In-Reply-To: <49279@nixpkgs.nixlore.dev>
References: <49279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49279#issuecomment-448929247
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit seems to be that there are still some old package versions installed in ~/.nix-profile.

Diagnose: `nix-env -q` shows some output

Fix: `nix-env --upgrade` or transfer everything show in `nix-env -q` to `environment.systemPackages`.

@coretemp Does that help?
