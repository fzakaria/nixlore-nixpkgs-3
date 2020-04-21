From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 21 Apr 2020 09:38:49 +0000
Message-ID: <83171.c617070606@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-617070606
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this should handle the hashes with options
```nix
rec {  
  regex =
    let
      sep = "\\$";
      base64 = "[a-zA-Z0-9./]+";
      id = "[a-z0-9-]+";
      value = "[a-zA-Z0-9/+.-]+";
      options = "${id}(=${value})?(,${id}=${value})*";
      scheme  = "${id}(${sep}${options})?";
      content = "${base64}${sep}${base64}";
    in
      "^${sep}${scheme}${sep}${content}$";

  validate = hash: builtins.match regex hash != null;

  results = map validate
  [ 
    ## valid but should fail

    # original DES hash
    "Kyq4bCxAXJkbg"

    ## valid and should match

    # MD5
    "$1$etNnh7FA$OlM7eljE/B7F1J4XYNnk81"
    # bcrypt
    "$2a$10$VIhIOofSMqgdGlL4wzE//e.77dAQGqntF/1dT7bqCrVtquInWy2qi"
    # SHA2 hashes
    "$5$9ks3nNEqv31FX.F$gdEoLFsCRsn/WRN3wxUnzfeZLoooVlzeF4WjLomTRFD"
    "$6$qoE2letU$wWPRl.PVczjzeMVgjiA8LLy2nOyZbf7Amj3qLIL978o18gbMySdKZ7uepq9tmMQXxyTIrS12Pln.2Q/6Xscao0"
    # SHA-512 with custom rounds
    "$6$rounds=1000000$9ks3nNEqv31FX.F$9PJ4NaW6zmi/iuQdVtOvFXB3wdtNC7k5GOHRtnEtpJAMdBJ7asunZpCuqfjyx2vZdqRRaS/z33EXI9Z.nkNEb."
    # PBKDF2 (unsupported on gnu/linux)
    "$sha1$40000$jtNX3nZ2$hBNaIXkt4wBI2o5rsi8KejSjNqIq"

    ## invalid and should fail
    "Still not giving it away :P"
    "aNonHashedPasssword3!"
    "aNonHa$hedPa$$swordWith$s"
    "sha1$40000$jtNX3nZ2$hBNaIXkt4wBI2o5rsi8KejSjNqIq"
  ];

}
```
