From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Fri, 11 Sep 2026 17:04:29 +0000
Message-ID: <553364.c5637914150@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5637914150
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260911170429.aQfRG3wwpEFM4GFiWwsLbEkJPYJTvac48uDvczJZyD8@z>

Hmm yes, if we want to fix the assumption that an option hierarchy is a finite DAG or tree

If we go in the JSON schema or OpenAPI route, the output could look like this

```nix
    {
      options = { /* root options tree */ };
      "$defs" = { /* shared / recursive submodule defs */ };
    }
```

I can try to see how to make that work (without the full full $defs design with cycle-breaking $defs + $ref mechanism, but at least to make the API future-proof)
