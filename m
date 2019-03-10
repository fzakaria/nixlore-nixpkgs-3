From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fromXML builtin?
Date: Sun, 10 Mar 2019 11:15:04 +0000
Message-ID: <57239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57239
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello fellow nixers,

While looking into building a Kodi-repository-ton-nix-packages-set converter, I have to parse an XML file containing the metadata of the repository.
Ideally I'd like to parse it to a Nix value and apply transformations to turn it into my desired form.

AFAIK, the is no XML parsing facilities in the builtins. XML being still quite widespread, this is quite surprising. Surely other packages have the same requirements. Are they each  implementing an ad-hoc parser? Did I look in the wrong place?

The parser wouldn't need to be fully sax or dom conformant but be able to turn simple XML to Nix expression:
```
nixExpr = fromXML(''
<outer>
  <tag1>42</tag1>
  <tag2>
    <tag3>some text</tag3>
  </tag2>
</outer>
''
);
# nixExpr = { tag1 = "42"; tag2.tag3 = "some text"};
```
In the longer term the parser could gain schema validation and typing ("42" -> 42) but those are not currently required.

Are there already established way to achieve that without writing a nix implementation (xml2json -> fromJSON -> nix) ?
Is anyone working on something like that?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57239
