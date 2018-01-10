From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Wed, 10 Jan 2018 16:41:53 +0000
Message-ID: <33685.c356660585@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-356660585
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr  should be fixed now

Keep in mind that this alters boot.kernelPackages, so if you have kernel overrides, you'll need to make sure to set `KALLSYMS_ALL y`, and it's unlikely to work with anything other than 4.9.  Unfortunately this also means a local kernel rebuild.
