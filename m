From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enum of integers
Date: Sat, 12 Sep 2015 14:00:44 +0000
Message-ID: <9826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9826
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good?
``` nix
show = v: let t = typeOf v;
            in if t == "string" then ''"${v}"''
          else if t == "int" then toString v
          else ''<${t}>'';
/* ... */
enum = name: values: nameValuePair name (mkOption { type = mkOptionType {
  name = "one of ${concatStringsSep ", " (map show values)}";
  check = flip elem values;
  merge = mergeOneOption;
};});
```
Examples:
```
The option value `strongswan.ca.foo.auto' in `<unknown-file>' is not a one of "ignore", "add".
The option value `strongswan.setup.charondebug.app' in `<unknown-file>' is not a one of -1, 0, 1, 2, 3, 4.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9826
