From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Add patches for kernel 5.1.
Date: Sun, 12 May 2019 09:09:49 +0000
Message-ID: <61249.c491578529@nixpkgs.nixlore.dev>
In-Reply-To: <61249@nixpkgs.nixlore.dev>
References: <61249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61249#issuecomment-491578529
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this doesn't actually work with these drivers, I was testing this with 418 drivers. I tried backporting but hit some issue about apparent breakage in linux acpi headers:
```
/nix/store/kaxpcplyarp30d6c5dxw5k742xzp6rrs-linux-5.1-dev/lib/modules/5.1.0/source/include/acpi/acpi_bus.h:44:25: error: unknown type name 'acpi_handle'; did you mean '__sighandler_t'?
```
