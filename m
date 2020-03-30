From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Mon, 30 Mar 2020 17:42:15 +0000
Message-ID: <83419.c606142490@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-606142490
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good; for the 2nd commit, can you amend the subject to:

`rippled, rippled-validator-keys-tool: update pinned boost versions`

EDIT: Actuall,y now I'm seeing this:
```
  /build/validator-keys-tool-d7774bc/src/test/ValidatorKeys_test.cpp:288:31: error: 'const class boost::optional<std::vector<unsigned char> >' has no member named 'first'
    288 |             BEAST_EXPECT (ret.first.size ());
        |                               ^~~~~
 ```
@GrahamcOfBorg build rippled-validator-keys-tool
