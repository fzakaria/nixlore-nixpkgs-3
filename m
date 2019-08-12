From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32loader: init at 0.5.0
Date: Mon, 12 Aug 2019 01:13:37 +0000
Message-ID: <66497.r273490461@nixpkgs.nixlore.dev>
In-Reply-To: <66497@nixpkgs.nixlore.dev>
References: <66497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66497#pullrequestreview-273490461
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you enable tests?

After examining you should be able to do this with
```nix
checkInputs = [ pytest ];

checkPhase = ''
  pytest --strict tests/unit
'';
```

> `checkInputs` docs
> * https://nixos.org/nixpkgs/manual/#ssec-check-phase

I also noticed that you didn't add a `maintainers` meta attribute.
Did you plan on maintaining this?
