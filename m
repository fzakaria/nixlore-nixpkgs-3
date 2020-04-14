From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 14 Apr 2020 21:41:25 +0000
Message-ID: <83171.c613695790@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-613695790
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I implemented the check using builtins.match. It wasn't easy because there is no actual standard behind the format used for the hashes and I had to come to a compromise between supporting obscure (read deprecated) schemes and catching common mistakes. Here's the expression I used to test the regex.

```nix
rec {  
  regex =
    let
      sep = "\\$";
      base64 = "[a-zA-Z0-9./]+";
      scheme = "[a-z0-9-]+";
      content = "${base64}${sep}${base64}";
    in
      "^${sep}${scheme}${sep}${content}$";

  validate = hash: builtins.match regex hash != null;

  results = map validate
  [ # valid but should fail
    "Kyq4bCxAXJkbg" # the original crypt() hash
    "$sha1$40000$jtNX3nZ2$hBNaIXkt4wBI2o5rsi8KejSjNqIq" #  PBKDF2 unsupported on gnu/linux

    # valid and should match
    "$1$etNnh7FA$OlM7eljE/B7F1J4XYNnk81"
    "$2a$10$VIhIOofSMqgdGlL4wzE//e.77dAQGqntF/1dT7bqCrVtquInWy2qi"
    "$5$9ks3nNEqv31FX.F$gdEoLFsCRsn/WRN3wxUnzfeZLoooVlzeF4WjLomTRFD"
    "$6$qoE2letU$wWPRl.PVczjzeMVgjiA8LLy2nOyZbf7Amj3qLIL978o18gbMySdKZ7uepq9tmMQXxyTIrS12Pln.2Q/6Xscao0"

    # invalid and should fail
    "Still not giving it away :P"
    "aNonHashedPasssword3!"
    "aNonHa$hedPa$$swordWith$s"
  ];

}
```
