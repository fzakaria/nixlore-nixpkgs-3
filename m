From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Sun, 04 Oct 2015 12:17:53 +0000
Message-ID: <10181.c145342743@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145342743
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do wonder what most distros do about this. I read through the thread on glibc ML (not very attentively), but it seemed unconclusive. Change of API and ABI of those glibc calls might not bring many problems.

Note that the problem only manifests when you actually attempt to get inode numbers (or file sizes) larger than 4G (they say).
