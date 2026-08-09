From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:42:03 +0000
Message-ID: <550761.c5231822714@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-5231822714
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809134203.6pOSDgRXEJlGiNW1c-Rho5mGL-8Hm-60o8A7AbtpHKo@z>

> A `passthru.propagatedCmakeFlags` could work if we prefer to stay in evaluation land. Example:
> 
> ```nix
> passthru.propagatedCmakeFlags = [
>   "-DQt6QuickTools_DIR=${lib.getLib finalAttrs.finalPackage}/lib/cmake/Qt6QuickTools"
> ];
> ```

How does this work on the consumer side? Is this handled automagically someho?
