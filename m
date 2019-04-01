From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Gradle-based applications
Date: Mon, 01 Apr 2019 17:03:04 +0000
Message-ID: <17342.c478661942@nixpkgs.nixlore.dev>
In-Reply-To: <17342@nixpkgs.nixlore.dev>
References: <17342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17342#issuecomment-478661942
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a POC for a `gradle2nix` tool: https://github.com/tadfisher/gradle2nix

It should be able to build itself with the included `default.nix`. Use it with `gradle2nix` in a project root.

There are a few pitfalls that I'm working out:

- It builds against Gradle 5.3, but there are a couple of APIs that it uses that aren't available on older Gradle versions, so it only supports Gradle 5.3+ right now.
- It only supports Maven dependencies. Ivy support is slightly less trivial but I will add it after writing tests.
- It resolves plugin marker dependencies and plugin repositories with internal APIs, which might be unavoidable.
- It's currently a `gradle` plugin in order to resolve plugins. However, this requires application via an init script. It could potentially resolve plugins as a `settings` plugin, and the project dependency resolution could be split out into a `project` plugin.
- I haven't looked into resolving `buildSrc` dependencies or overriding repos for `buildSrc` projects.
