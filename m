From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add xf86-video-amdgpu
Date: Sun, 21 Aug 2016 16:17:34 +0000
Message-ID: <17682.c241266601@nixpkgs.nixlore.dev>
In-Reply-To: <17682@nixpkgs.nixlore.dev>
References: <17682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17682#issuecomment-241266601
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked through kernel source. This switch enables things like this in various files:

```
                case CHIP_BONAIRE:
                case CHIP_HAWAII:
                        amd_pp->ip_funcs = &ci_dpm_ip_funcs;
                        break;
                case CHIP_KABINI:
                case CHIP_MULLINS:
                case CHIP_KAVERI:
                        amd_pp->ip_funcs = &kv_dpm_ip_funcs;
                        break;
```

That is, it adds new cases to switches with chip names and new entries for PCI id tables -- things like that. I haven't seen any other usage of this switch so I believe it's safe for existing hardware.
