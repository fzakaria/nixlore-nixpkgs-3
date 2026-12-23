From: "pepethelis" <pepethelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-auth: init at 0.2.8
Date: Wed, 23 Dec 2026 02:05:10 +0000
Message-ID: <515497.c7975851631@nixpkgs.nixlore.dev>
In-Reply-To: <515497@nixpkgs.nixlore.dev>
References: <515497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515497#issuecomment-7975851631
X-GitHub-Login: pepethelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this! Upstream is at [v0.4.1](https://github.com/Loongphy/codex-auth/releases/tag/v0.4.1) now, which needs Zig ≥ 0.17.1 (`minimum_zig_version` in `build.zig.zon`), so `zig_0_15` no longer builds it. Would you mind updating the PR? Here is a version I've been using that builds on x86_64-linux against nixos-26.11 (`zig_0_17` 0.17.1):

`pkgs/by-name/co/codex-auth/package.nix`
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  zig_0_17,
  installShellFiles,
  versionCheckHook,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "codex-auth";
  version = "0.4.1";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "Loongphy";
    repo = "codex-auth";
    tag = "v${finalAttrs.version}";
    hash = "sha256-s3pmuZm5r2vXLiljgWtr91hKHJAA9F6EMUJub3cmtyk=";
  };

  nativeBuildInputs = [
    zig_0_17.hook
    installShellFiles
  ];

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd codex-auth \
      --bash <($out/bin/codex-auth completion bash) \
      --fish <($out/bin/codex-auth completion fish) \
      --zsh <($out/bin/codex-auth completion zsh)
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "CLI tool to switch and manage OpenAI Codex accounts";
    homepage = "https://github.com/Loongphy/codex-auth";
    changelog = "https://github.com/Loongphy/codex-auth/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ alyamanmas ];
    mainProgram = "codex-auth";
    platforms = lib.platforms.unix;
  };
})
```
Changes compared to the current diff:

- 0.2.8 → 0.4.1, `zig_0_15` → `zig_0_17`
- `finalAttrs` instead of `rec`, `tag =` instead of `rev =`
- shell completions for bash/fish/zsh from `codex-auth completion <shell>`
- `versionCheckHook` (passes: `codex-auth --version` prints `codex-auth 0.4.1`) and `nix-update-script`
- `platforms = lib.platforms.unix`: I couldn't test Windows, and the completions/install check assume a native build. Feel free to keep your platform list if it works for you

It passes `nixfmt --check`. I have only tested x86_64-linux, not Darwin.
