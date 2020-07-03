From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Fri, 03 Jul 2020 23:36:56 +0000
Message-ID: <86169.rc449719712@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r449719712
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    tslint '{src,test,mocks}/**/*.{ts,tsx,js,jsx}' --project ./tsconfig.json
> +    jest --testRegex '\.test\.tsx?$'
> +
> +    # npm run test:integration
> +    # jest --testRegex '\.itest\.ts$'
> +  '';
> +
> +  installPhase = ''

Thanks.

This seem to be related to code signing (see the `at MacPackager.signApp` in the error stack trace) which is indeed doomed to fail in the nix builder.

When I run it from linux code signing is disabled by default (see output below):
```bash
$ release_darwin_dir
  • electron-builder  version=22.5.1 os=4.19.84
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=release/builder-effective-config.yaml
  • packaging       platform=darwin arch=x64 electron=7.3.1 appOutDir=release/mac
  • copying Electron  source=/home/rgauthier/dev/gopass-ui/release/electron-dist/Electron.app destination=/home/rgauthier/dev/gopass-ui/release/mac/Electron.app
  • skipped macOS application code signing  reason=supported only on macOS
```
I push another version which sets env var `CSC_IDENTITY_AUTO_DISCOVERY=false` to disable code signing.
According to both <https://github.com/electron-userland/electron-builder/issues/1446> and <https://www.electron.build/code-signing> this should be the way to disable it. Now will it fail to run because not signed, I cannot tell.. Any idea?

If I rely default value for:

> `readonly` = `false` Boolean - Whether to fail if the application is not signed (to prevent unsigned app if code signing configuration is not correct).

excerpt from <https://www.electron.build/configuration/configuration>

it should not fail.

Can you try again? Crossing fingers!
