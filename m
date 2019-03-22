From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setAttrByPath should take a set as an argument
Date: Fri, 22 Mar 2019 18:31:36 +0000
Message-ID: <58133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58133
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`setAttrByPath` currently takes two arguments, the key and the value, and returns a new set where the given key is set to the given value. While `setAttr` takes a set, key, and value, but does not allow for full paths like implied by the name of the function at hand. I think it would fit better into the `attrsets` module by taking a set as an argument as well so `setAttrByPath : Set -> [String] -> a -> Set`. `setAttr` can then be defined in terms of `setAttrByPath`, and we can also add a new function that covers the old behaviour, also defined in terms of `setAttrByPath`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58133
