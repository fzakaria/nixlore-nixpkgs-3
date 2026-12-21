From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Mon, 21 Dec 2026 11:54:45 +0000
Message-ID: <566470.rc5000755173@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4762437575@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4762437575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r5000755173
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221115445.Kd-EEBu6DM5ym_eQO08JJqfHAew_aviL3jsHGK7b5P4@z>

> diff --git a/nixos/tests/t3code.nix b/nixos/tests/t3code.nix
> @@ -0,0 +1,22 @@
> [...]
> +    machine.succeed("curl --fail -s --max-time 10 http://127.0.0.1:3773/ | grep -i '<html'")
> +    machine.succeed("su - t3code -c 't3 auth pairing create --json' | grep credential")
> +    machine.succeed("su - t3code -c 'mkdir project && t3 project add project && t3 thread start --provider codex --model gpt-6-astra project hello'")
> +    machine.wait_until_succeeds("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'Agent scopes are on'")
> +    machine.wait_until_succeeds("grep -l 't3code-codex-.*\\.scope' /proc/$(pgrep -u t3code -f 'codex app-server' | head -1)/cgroup")
> +  '';
> +
> +  meta.maintainers = with lib.maintainers; [

inherited, but with me added on top for this service module only.
