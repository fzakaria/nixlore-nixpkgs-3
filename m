From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Mon, 25 May 2020 17:37:17 +0000
Message-ID: <87726.c633663706@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-633663706
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we could file a patch upstream to move the whole shebang to a java variable so we could substitute it out on our end, whst do you think? Might be difficult to keep maintaining this revert.
> 
> @kalbasit I tried to implement that idea:
> ```diff
> --- a/src/main/java/com/google/devtools/build/lib/bazel/rules/python/BazelPythonSemantics.java	2020-05-25 14:46:01.608403087 +0200
> +++ b/src/main/java/com/google/devtools/build/lib/bazel/rules/python/BazelPythonSemantics.java	2020-05-25 14:50:52.881398320 +0200
> @@ -238,14 +238,15 @@
>          // TODO(#8685): Remove this special-case handling as part of making the proper shebang a
>          // property of the Python toolchain configuration.
>          String pythonExecutableName = OS.getCurrent() == OS.OPENBSD ? "python3" : "python";
> +        String pythonShebang = "#!/usr/bin/env " + pythonExecutableName;
>          ruleContext.registerAction(
>              new SpawnAction.Builder()
>                  .addInput(zipFile)
>                  .addOutput(executable)
>                  .setShellCommand(
>                      shExecutable,
> -                    "echo '#!/usr/bin/env "
> -                        + pythonExecutableName
> +                    "echo '"
> +                        + pythonShebang
>                          + "' | cat - "
>                          + zipFile.getExecPathString()
>                          + " > "
> 
> ```
> 
> and then replacing the `pythonShebang` variable with
> ```sh
> substituteInPlace "$path" \
>   --replace '+ pythonShebang' "+ \"${python3}/bin/python\"" \
>   ...
> ```
> What do you think?

Yes that's what I meant! I doubt upstream will kill this patch because it changes nothing on their end but allows us to sed the var on our side :+1:
