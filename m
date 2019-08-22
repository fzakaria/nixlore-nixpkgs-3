From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Thu, 22 Aug 2019 01:13:23 +0000
Message-ID: <67222.c523706627@nixpkgs.nixlore.dev>
In-Reply-To: <67222@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#issuecomment-523706627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS tests are annoying like that, I need to redirect `stderr` to `stdout` like `gnome-desktop-testing-runner -d '${pkgs.graphene.installedTests}/share' graphene-1.0/quad.test 2>&1` to be able to see everything in context:

```
Running test: graphene-1.0/quad.test

  graphene_quad_t
    has bounds
      ✓ converting rect corners into a quad yields the same bounds
      ✓ converting a rect into a quad yields the same bounds
      ✓ point[0] to be top left
free(): invalid pointer
FAIL: graphene-1.0/quad.test (Child process killed by signal 6)
```

Opened an issue: https://github.com/ebassi/graphene/issues/168
