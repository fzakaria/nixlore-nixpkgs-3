From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Fri, 02 Jun 2017 12:15:16 +0000
Message-ID: <26275.c305769572@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-305769572
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this also does not work on darwin currently as far as I can see.

I experienced several issues:
-  For [this substituteInPlace](https://github.com/holidaycheck/nixpkgs/commit/ba4a71b405514db37203a7e3e7f4f3c00508b10a) the target file does not exist anymore.
- Some tests are failing (maybe those were the ones that you commented out just recently, they were related to llvm debuginfo)
- When setting `doCheck` to false and (successfully) compiling rust, our actual project fails with an llvm error: `failed to build archive: bad archive: truncated or malformed archive`
