From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 21:58:49 +0000
Message-ID: <28600.c325227507@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325227507
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have an idea, keen to hear your suggestion.

See these three lines https://github.com/sjmackenzie/fractalide/blob/master/support/unifySchema.nix#L13-L15

The `unifySchema.nix` file composes user defined capnproto schema snippets into one file to be compiled by the capnproto compiler. If there are duplicate snippets used in arbitrarily deep composition trees the capnproto compiler will complain and not build the composed schema.

The $edges array essentially points to a list of top level capnproto schema snippet compositions. So instead of iterating over $edges I'd like to simply pass $edges into `findInputs` i.e. `findInputs $edges propagated propagated-build-inputs` and I'll get a unique list of derivations *despite* some capnproto schemas using duplicate capnproto schema snippets. 

Using the Original Post as an example: say derivation A depends on B and B1 and derivation A1 depends and B1 by iterating over $derivs (which consists of A and A1) I'll get a duplicate B1. Hence it would be super if I could just pass in $derivs to `findInputs` and `findInputs` takes care of uniqueness. Hence removing side effects.

Currently if I use `findInputs $edges propagated propagated-build-inputs` in fractalide I get this error:

```
$ nix-build -A nodes.fvm_rs_find_node
these derivations will be built:
  /nix/store/47jayd8fh4zhv5w1m2bni6z1z2nzi2fi-fvm_rs_find_node_rs.drv
  /nix/store/vyng5m0gg06hhaxcz9gx851axw5s3a9q-rustfbp.drv
  /nix/store/n50np4c3ffjqvsnx5ry665yn7bq34mym-fvm_rs_find_node.drv
building path(s) ‘/nix/store/s4wnd56nzya77h4l3y0y5vlaiqq5dlqw-fvm_rs_find_node_rs’
building path(s) ‘/nix/store/fizshvhqpj98db1sz0mi7axanqlzpw9p-rustfbp’
building
/nix/store/4ga70wn23hh5k2bsi7d56wlkfz4s3dji-stdenv/setup: line 296: /nix/store/1q1w1qnsd745yzyj6l9x48a16n34amaa-FsPathOption[*]: bad substitution
builder for ‘/nix/store/47jayd8fh4zhv5w1m2bni6z1z2nzi2fi-fvm_rs_find_node_rs.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/n50np4c3ffjqvsnx5ry665yn7bq34mym-fvm_rs_find_node.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/n50np4c3ffjqvsnx5ry665yn7bq34mym-fvm_rs_find_node.drv’ failed
```
