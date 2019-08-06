From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Tue, 06 Aug 2019 11:02:04 +0000
Message-ID: <43680.c518622169@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-518622169
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got it. Give OmniSharp the MSBuildExtensionsPath from #66134. In the example project from above

```bash
% cat omnisharp.json 
{
    "MsBuild": {
        "MSBuildExtensionsPath": "/nix/store/sn4h4a3qbp11yng2621yqzk16blvn6bw-msbuild-16.3+xamarinxplat.2019.07.26.14.57/lib/mono/xbuild"
    }
}
```
kill vscode and rerun `code .`

OmniSharp is not complaining with errors on startup any more, and auto-completion in C# is working.
