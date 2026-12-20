From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.exinst-base: fix test macro expansion on Darwin
Date: Sun, 20 Dec 2026 11:16:18 +0000
Message-ID: <604971.c7885660196@nixpkgs.nixlore.dev>
In-Reply-To: <604971@nixpkgs.nixlore.dev>
References: <604971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604971#issuecomment-7885660196
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604971`
Commit: `81a3a3fc61f837118cb5f54545890ebdd72666ce`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- haskellPackages.exinst-aeson
- haskellPackages.exinst-serialise
- haskellPackages.exinst-cereal
- haskellPackages.exinst-bytes

  ✅ 1 package built:

- haskellPackages.exinst-base

---

Error logs: `aarch64-darwin`

haskellPackages.exinst-aeson
<pre>    • Illegal head of an instance declaration: ‘c (X3
                                                     True False True)’.
      Instance heads must be of the form
        C ty_1 ... ty_n
      where ‘C’ is a class.
    • In the instance declaration for ‘c (X3 &#x27;True &#x27;False &#x27;True)’
    |
186 | INSTANCETRON(Aeson.FromJSON)
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          ^^^^^^^^^^^^^^^^^^^^^^^^^

tests/Main.hs:186:561: error: [8;;https://errors.haskell.org/messages/GHC-53946GHC-539468;;]
    • Illegal head of an instance declaration: ‘c (X3 True True True)’.
      Instance heads must be of the form
        C ty_1 ... ty_n
      where ‘C’ is a class.
    • In the instance declaration for ‘c (X3 &#x27;True &#x27;True &#x27;True)’
    |
186 | INSTANCETRON(Aeson.FromJSON)
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.exinst-serialise
<pre>    • Illegal head of an instance declaration: ‘c (X3
                                                     True False True)’.
      Instance heads must be of the form
        C ty_1 ... ty_n
      where ‘C’ is a class.
    • In the instance declaration for ‘c (X3 &#x27;True &#x27;False &#x27;True)’
    |
186 | INSTANCETRON(Cborg.Serialise)
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^

tests/Main.hs:186:570: error: [8;;https://errors.haskell.org/messages/GHC-53946GHC-539468;;]
    • Illegal head of an instance declaration: ‘c (X3 True True True)’.
      Instance heads must be of the form
        C ty_1 ... ty_n
      where ‘C’ is a class.
    • In the instance declaration for ‘c (X3 &#x27;True &#x27;True &#x27;True)’
    |
186 | INSTANCETRON(Cborg.Serialise)
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          ^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.exinst-cereal
<pre>    • Illegal head of an instance declaration: ‘c (X3
                                                     True False True)’.
      Instance heads must be of the form
        C ty_1 ... ty_n
      where ‘C’ is a class.
    • In the instance declaration for ‘c (X3 &#x27;True &#x27;False &#x27;True)’
    |
190 | INSTANCETRON(Cer.Serialize)
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^

tests/Main.hs:190:552: error: [8;;https://errors.haskell.org/messages/GHC-53946GHC-539468;;]
    • Illegal head of an instance declaration: ‘c (X3 True True True)’.
      Instance heads must be of the form
        C ty_1 ... ty_n
      where ‘C’ is a class.
    • In the instance declaration for ‘c (X3 &#x27;True &#x27;True &#x27;True)’
    |
190 | INSTANCETRON(Cer.Serialize)
    |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        ^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

---

Seems like related packages have potentially similar problems?

I'd really prefer if we could do something that wouldn't require us to carry such a patch.
