From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fromXML builtin?
Date: Sun, 20 Nov 2022 08:06:35 +0000
Message-ID: <57239.c1321065629@nixpkgs.nixlore.dev>
In-Reply-To: <57239@nixpkgs.nixlore.dev>
References: <57239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57239#issuecomment-1321065629
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> achieve that without writing a nix implementation

sounds scary, but its easy with nix-parsec

xml parser in https://github.com/nprindle/nix-parsec/pull/6

more string parsers in https://nixos.wiki/wiki/String-parsing_in_Nix

> `nixExpr = { tag1 = "42"; tag2.tag3 = "some text"};`

every xml node is a mix of set and list (attributes and children)
that's why there is no `builtins.fromXML` and `builtins.toXML`

the mapping from XML to Nix looks more like

```yaml
- root
  children:
    - tag: outer
      children:
        - text: "\n  "
        - tag: tag1
          children:
            - text: "42"
        - text: "\n  "
        - tag: tag2
          children:
            - text: "\n    "
            - tag: tag3
              children:
                - text: "some text"
            - text: "\n  "
        - text: "\n"
```

(note to self: todo: write print-nix.nix)
