From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: tmpOnTmpfs size option
Date: Wed, 15 Mar 2017 11:00:21 +0000
Message-ID: <23912.c286709083@nixpkgs.nixlore.dev>
In-Reply-To: <23912@nixpkgs.nixlore.dev>
References: <23912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23912#issuecomment-286709083
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know i can do this instead (copied from one of my machines):

```
let
  tmpfsOpts = [ "nosuid" "nodev" "relatime" "size=14G" ];
in
...
  fileSystems."/tmp" = {
    fsType = "tmpfs";
    device = "tmpfs";
    options = tmpfsOpts;
  };
...
```

but I don't like having a nice option for this, and still using the "manual" way.
