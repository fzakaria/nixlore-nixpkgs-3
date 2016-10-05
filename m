From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Wed, 05 Oct 2016 20:46:41 +0000
Message-ID: <19231.c251794521@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-251794521
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I've tried different combinations (on/off; dri2/3, etc) of:

```
      videoDrivers = [ "modesetting" ];
      deviceSection = ''
        Option "DRI" "2"
        Option "TearFree" "true"
      '';
      useGlamor = true;
```

and tearing is present with all of them.
