From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions.python-language-server: init
Date: Tue, 01 Oct 2019 11:03:07 +0000
Message-ID: <70058.c536985275@nixpkgs.nixlore.dev>
In-Reply-To: <70058@nixpkgs.nixlore.dev>
References: <70058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70058#issuecomment-536985275
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what I am doing: I've added `autoPatchelfHook` and then added libraries until the build succeeded.
When coc-python starts the mpls server, it now errors with:
```
Couldn't find a valid ICU package installed on the system. Set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode.GetGlobalizationInvariantMode()
   at System.Globalization.GlobalizationMode..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.FormattableString.Invariant(System.FormattableString)
   at Microsoft.Python.Core.Services.ServiceManager.AddService(System.Object, System.Type)
   at Microsoft.Python.LanguageServer.Services.CoreShell..ctor()
   at Microsoft.Python.LanguageServer.Services.CoreShell.Create()
   at Microsoft.Python.LanguageServer.Server.Program.Main(System.String[])
[Error  - 7:34:50 PM] Connection to server got closed. Server will not be restarted.
[Error  - 7:34:50 PM]
```
This can be prevented by writing/patching Microsoft.Python.LanguageServer.runtimeconfig.json with
```
{
"runtimeOptions": {
    "configProperties": {
        "System.Globalization.Invariant": true
    }
}
}
```
(or by adding `icu` to the buildInputs)

The follow up problem I meet is the server crashing with
```
##########Linting Output - mypy##########
No usable version of libssl was found
```
Not sure how to solve that, I guess I could strace ...
It seems like wrapping MPLS in a dotnet environment could solve several of the previous problems
https://docs.microsoft.com/en-us/dotnet/core/linux-prerequisites?tabs=netcore30

Not sure how to progress from there
