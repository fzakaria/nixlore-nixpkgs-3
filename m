From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Mon, 21 Jan 2019 05:34:28 +0000
Message-ID: <54378.c455953411@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-455953411
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As others warned, the 18.09 installer fails even with this kernel param because of something about not finding the root disk of the installer ISO.

Using either `noapic` or `acpi=noirq` both seem to work; I didn't try using both at once.
