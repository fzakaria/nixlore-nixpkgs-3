From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No cursor themes in Xfce
Date: Tue, 04 Apr 2017 16:51:38 +0000
Message-ID: <21442.c291562437@nixpkgs.nixlore.dev>
In-Reply-To: <21442@nixpkgs.nixlore.dev>
References: <21442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21442#issuecomment-291562437
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aloiscochard The workaround is to add these to your configuration.nix (this is what my patch makes the default):
```
environment.variables.XCURSOR_PATH = "$HOME/.icons";
environment.profileRelativeEnvVars.XCURSOR_PATH = [ "/share/icons" ];
```
