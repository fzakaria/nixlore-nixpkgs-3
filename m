From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asound.conf configurability (problem with sound on Dell XPS 13)
Date: Sat, 17 Jan 2015 09:38:28 +0000
Message-ID: <5755.c70360769@nixpkgs.nixlore.dev>
In-Reply-To: <5755@nixpkgs.nixlore.dev>
References: <5755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5755#issuecomment-70360769
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that you can override settings and write `asound.conf` in `configuration.nix` through the `sound.extraConfig` option. For example:

```
  sound.extraConfig =
    ''
      defaults.pcm.!card 1
      defaults.ctl.!card 1
    '';
```
