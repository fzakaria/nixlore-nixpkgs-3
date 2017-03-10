From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: splitString illogical behaviour
Date: Fri, 10 Mar 2017 00:06:17 +0000
Message-ID: <23681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23681
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment (nixpkgs 183eeb3c0fdac8de3146aedaa6028b474f96db6f), `lib.splitStrings ":" ":a:" == ["" "a:"]`

I would have expected the result to either be `["" "a" ""]` or `[":a:"]`, not a different behavior with separators at the beginning and end of the string.

I would like to try and fix this, but the function seems quite used (51 occurrences). What do you think is a possible way forward? Just run through all points in the code where the function is used and check the proposed change doesn't break things? Keep the current function and add another one for handling a "saner" version of it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23681
