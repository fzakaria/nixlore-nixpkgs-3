From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using PROMP_COMMAND in programs.bash.promptInit stopped working in vte terminals
Date: Fri, 23 Aug 2019 14:04:54 +0000
Message-ID: <67312.c524328216@nixpkgs.nixlore.dev>
In-Reply-To: <67312@nixpkgs.nixlore.dev>
References: <67312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67312#issuecomment-524328216
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ahh this is unexpected because profile.d scripts are sourced before the bashrc file and PROMPT_COMMAND setting.
> 
> I'm not sure what to do to make this run earlier but still only for interactive.
> 
> Edit: I think this will make it happen first
> 
> ```diff
> diff --git a/nixos/modules/config/vte.nix b/nixos/modules/config/vte.nix
> index 9024ceddaee..d4a8c926fef 100644
> --- a/nixos/modules/config/vte.nix
> +++ b/nixos/modules/config/vte.nix
> @@ -42,7 +42,7 @@ in
>  
>    config = mkMerge [
>      (mkIf config.programs.bash.vteIntegration {
> -      programs.bash.interactiveShellInit = vteInitSnippet;
> +      programs.bash.interactiveShellInit = mkBefore vteInitSnippet;
>      })
>  
>      (mkIf config.programs.zsh.vteIntegration {
> ```
> 
> @romildo Can you check if that works for you?

Yes, it works for me.

![Screenshot from 2019-08-23 11-02-46](https://user-images.githubusercontent.com/1217934/63598328-b2ad1f80-c595-11e9-9b70-25f41e79b0e2.png)


> Also, you should update your config to include `$(__vte_osc7)` in your prompt.

When I set the bash prompt in `configuration.nix`, a function `set_prompt_jrm` is defined, and a call to it is appended to `PROMPT_COMMAND`. If `PROMPT_COMMAND` already has a call to `__vte_prompt_command` (which already runs `$(__vte_osc7)`), this call remains there. So I think that `$(__vte_osc7)` should not be explicitly included in my prompt.
