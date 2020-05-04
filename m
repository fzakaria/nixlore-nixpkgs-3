From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia_x11 uses non-standard ICD filename
Date: Mon, 04 May 2020 11:11:08 +0000
Message-ID: <86620.c623401867@nixpkgs.nixlore.dev>
In-Reply-To: <86620@nixpkgs.nixlore.dev>
References: <86620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86620#issuecomment-623401867
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we would need to also add an arch suffix, like in the mesa package
```
/nix/store/iwwfzyd72a37nbfmq0p7pxqxan5zj1hk-mesa-19.1.3-drivers/share/vulkan/icd.d
intel_icd.x86_64.json  radeon_icd.x86_64.json
```
The nvidia package contains both 32 and 64 bit version of the associated library file.
