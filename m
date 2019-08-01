From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Thu, 01 Aug 2019 13:29:44 +0000
Message-ID: <65475.c517288504@nixpkgs.nixlore.dev>
In-Reply-To: <65475@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#issuecomment-517288504
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a frontend, so just sequoia is probably too generic. If it really makes sense, rename it, otherwise, avoid renaming.

@FRidh the package certainly provides a command line frontend and libraries to use with Python and C (ffi). IMHO, a division between the two wouldn't make sense by naming them differently but it'll better handled on an `outputs` level. Do you think it'll be wise to add `outputs = [ "bin" "dev" ]` or something alike? According to my pour experience in packaging for Nix, this is usually meant for packages which are very large in size. As this is not the case, I tend to think it'll be better to leave it as is - one output.
