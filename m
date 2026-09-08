From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Tue, 08 Sep 2026 12:56:57 +0000
Message-ID: <553364.c5585488077@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5585488077
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908125657.LQb3UtxHW5D5DVXuK7y9JncN7w1H2LJVv8tqufokZ40@z>

If we end up redesigning the option docs recursing there are some larger outstanding issues I'd like to address at some point in the future, where the current mechanics loose information.

1. FreeformType
2. RecursiveType
3. Either types

Both lead to notable gaps in the current option documentation. An algorithm that processes options should not loose that information.
How do the new mechanics solve that? Because to address those I think we need a more fundamental discussion about data representation. 

Recursive types are one of the bigger ones here and if we change the representation format, we should choose a format that we don't need to break soon again.
