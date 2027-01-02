From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 03:03:16 +0000
Message-ID: <519141.c8297411533@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#issuecomment-8297411533
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes. Stats diff for `pkgs.firefox`:
```json
{
  "attrset": {
    "lookups": "-1.42%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "-0.03%"
  },
  "memoryBytes": {
    "envs": "+0.06%",
    "list": null,
    "sets": null,
    "symbols": "+0%",
    "values": "+0.03%",
    "total": "+0.01%"
  },
  "speed": {
    "primops": "+0%",
    "functionCalls": "+0%",
    "thunksMade": "+0.08%",
    "thunksAvoided": "+0%"
  }
}
```
For real time, I used:
```
perf stat -d --event instructions:u nix-instantiate --eval --expr '(import ./. {}).firefox.outPath'
```
Instructions go from about 8.944 million to 8.942 million. So very small pickings, but I think these types of changes are always good for readability and cleanliness.
