From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add ocsigen_start
Date: Sat, 04 Mar 2017 16:47:15 +0000
Message-ID: <23487.c284163773@nixpkgs.nixlore.dev>
In-Reply-To: <23487@nixpkgs.nixlore.dev>
References: <23487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23487#issuecomment-284163773
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two attributes `ocsigen_server` and `ocsigen_server_pgocaml` have the same value (in the second, you explicitly set the `pgocaml` parameter to its default value). If you really want a version of `ocsigenserver` build without PostgreSQL support, then you may add a call with `{ pgocaml = null; }`. An other possibility is to add a boolean argument, say `pgSupport`, that defaults to `false`, and that is set to `true` in the `ocsigen_server_pgocaml` attribute.

Please do not introduce arbitrary mismatches between package name, attribute name, directory name, etc. For instance, you should use `ocsigen-toolkit` everywhere (with a dash).

Is `ocsigen-i18n` an OCaml library? If not, then `createFindlibDestdir` should be `false`. Otherwise, something is wrong in the build since nothing is installed in that directory.

`buildOCaml` sets the `meta.platforms` for you: no need to override it.
