From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.7.0.1 -> 1.7.1
Date: Fri, 15 May 2020 15:07:07 +0000
Message-ID: <87572.c629287718@nixpkgs.nixlore.dev>
In-Reply-To: <87572@nixpkgs.nixlore.dev>
References: <87572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87572#issuecomment-629287718
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that a very similar error is present in `yoshimi-1.7.0.1`:

```
/build/yoshimi-1.7.0.1/src/LV2_Plugin/YoshimiLV2Plugin.cpp:80:23: error: invalid conversion from 'void* (*)(const _LV2_Descriptor*, double, const char*, const LV2_Feature* const*)' to 'void* (*)(const LV2_Descriptor*, double, const char*, const LV2_Feature* const*)' [-fpermissive]
   80 |     YoshimiLV2Plugin::instantiate,
      |     ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
      |                       |
      |                       void* (*)(const _LV2_Descriptor*, double, const char*, const LV2_Feature* const*)
```

I just got this error today from the nixpkgs-unstable channel, but I don't know what changed in master that could have caused this.
