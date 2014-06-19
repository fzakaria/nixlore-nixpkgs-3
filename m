From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Thu, 19 Jun 2014 07:41:15 +0000
Message-ID: <2999.c46532096@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-46532096
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Custom stuff: I'd use the same format, only put in-place. URI link to the license should be enough, I think (as for the common licenses).
- Unfree stuff: maybe we should use an attribute like `isFree = false;`. People could provide more info by the usual attributes, notably the link. (If not defined, it would be assumed `isFree = true;` as it's so in most cases.) Also, Hydra might care about `isRedistributable = false;` rather than about freeness, as HW-related important stuff is often ufree but redistributable.
- Currently often "unfree" is chosen when there's a danger of patent encumberment. I'd personally put this information separately, maybe outside licensing like `meta.isEncumbered`.
