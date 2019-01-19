From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Sat, 19 Jan 2019 15:43:29 +0000
Message-ID: <40388.c455790792@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-455790792
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same annoying issue since few months ago

I have a [Gigabyte Sabre 15](https://www.gigabyte.com/Laptop/Sabre-15)

| Type | Hardware in my laptop |
| :-- | :-- |
| CPU | 7th Generation Intel® Core™ i7-7700HQ |
| Video Graphics | Intel® HD Graphics 630 |
| Video Graphics | NVIDIA® GeForce® GTX 1050 Ti GDDR5 4GB |

I added this to my `configuration.nix`
```nix
{
    # ...
    boot.kernelParams = [
        "acpi_osi=! acpi_osi=\"Windows 2009\""
    ];
    # ...
}
```

And it works ! \o/ (even if i don't understand how and why)
Thank you so much
