From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] pythonPackages.google-cloud-*: init all 37 modules
Date: Sat, 03 Nov 2018 07:25:17 +0000
Message-ID: <49657.c435567034@nixpkgs.nixlore.dev>
In-Reply-To: <49657@nixpkgs.nixlore.dev>
References: <49657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49657#issuecomment-435567034
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you envision maintaining, that is, updating these packages? @r-ryantm only updates the source, whereas we might want to update more things. Maybe it's an idea to generate with your tool `generated.nix`, and then use `.overridePythonAttrs` in `default.nix`? There is a memory consideration here but it would allow for more automated maintenance.

Meta packages are not worth adding until another package requires them.
