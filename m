From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 10:46:22 +0000
Message-ID: <45728.rc215580187@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215436656@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215580187
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -704,6 +704,42 @@ overrides = super: self: rec {
> [...]
> +      /even
> +      /more
> +      /commands
> +    '';
> +  };
> +}</programlisting>
> +    These values can be overridden manually when running
> +    <literal>weechat --run-command "your-commands"</literal>.

It *is* a bit of complexity (especially for a bash script), but I think it is worth it because the alternative can be very confusing. This should do the trick (assuming `init` is set correctly):

```bash
#!/bin/sh
init="" # init script

new_args=()
# remove --run-command arguments and remember their commands
while [ $# -gt 0 ]; do
	if [[ "$1" == "--run-command" ]] || [[ "$1" == "-r" ]]; then
		# subsequent `--run-commands` override the previous ones, as is default weechat behaviour
		commands_to_run="$2"
		shift
	else
		new_args+=("$1")
	fi
	shift
done

new_args+=("--run-command" "$init;$commands_to_run")

exec weechat "${new_args[@]}"

```
