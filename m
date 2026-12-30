From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 30 Dec 2026 16:11:59 +0000
Message-ID: <604293.c8226914909@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#issuecomment-8226914909
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230161159.4skVOgqkMyAx3FRZpIFs8YnZ7J5zg-VcZnQbs1oA2IQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604293`
Commit: `d40ed8783cb6a2e69eba56d7e4876f797b369f47`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pumpkin

---

pumpkin
<pre>
---- component_declares_the_mixed_v0_2_world stdout ----

thread &#x27;component_declares_the_mixed_v0_2_world&#x27; (51496) panicked at crates/pumpkin-plugin-api/tests/component.rs:68:9:
building the fixture component failed

---- async_handler_awaits_a_host_import_while_other_calls_proceed stdout ----

thread &#x27;async_handler_awaits_a_host_import_while_other_calls_proceed&#x27; (51495) panicked at crates/pumpkin-plugin-api/tests/component.rs:68:9:
building the fixture component failed

failures:
    async_handler_awaits_a_host_import_while_other_calls_proceed
    component_declares_the_mixed_v0_2_world
    sdk_helpers_and_registered_callbacks_run_in_a_component

test result: FAILED. 0 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 19.21s

error: test failed, to rerun pass `-p pumpkin-plugin-api --test component`</pre>
