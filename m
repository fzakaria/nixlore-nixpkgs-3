From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Sat, 30 Dec 2017 23:24:13 +0000
Message-ID: <33213.c354574356@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#issuecomment-354574356
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare:
```
  wrapperScript = ''
    if [ -e /host/etc/NIXOS ]; then
      echo "**" >&2
      echo "WARNING: Steam is not set up. Add the following options to /etc/nixos/configuration.nix" >&2
      echo "and then run `sudo nixos-rebuild switch`:" >&2
      echo "{" >&2
      echo "hardware.opengl.driSupport32Bit = true;" >&2
      echo "hardware.pulseaudio.support32Bit = true;" >&2
      echo "}" >&2
      echo "**" >&2
    fi
  '';
```
and:
```
  wrapperScript = ''
    if [ -e /host/etc/NIXOS ]; then
      cat <<EOF >&2
**
WARNING: Steam is not set up. Add the following options to /etc/nixos/configuration.nix
and then run `sudo nixos-rebuild switch`:
{ 
  hardware.opengl.driSupport32Bit = true;
  hardware.pulseaudio.support32Bit = true;
}
**
EOF
    fi
  '';
```
Breaking indentation is actually a feature: it lets you fit 80 chars in a line no matter how deep your shell script is nested up to that point.
