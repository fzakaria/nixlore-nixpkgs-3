From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Android_studio_can=E2=80=99t_open_docs_in_external_browser_?= =?utf-8?q?b/c_of_FHSenv?=
Date: Mon, 18 Sep 2017 13:33:51 +0000
Message-ID: <29513.c330222227@nixpkgs.nixlore.dev>
In-Reply-To: <29513@nixpkgs.nixlore.dev>
References: <29513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29513#issuecomment-330222227
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @chaoflow (the Chromium part might be interesting for you)

I managed to successfully launch Chromium without the "SUID sandbox helper binary" simply by removing the code from the Bash script (i.e. even without `--disable-setuid-sandbox`):
```bash
    if [ -x "/run/wrappers/bin/${sandboxExecutableName}" ]
    then
      export CHROME_DEVEL_SANDBOX="/run/wrappers/bin/${sandboxExecutableName}"
    else
      export CHROME_DEVEL_SANDBOX="$sandbox/bin/${sandboxExecutableName}"
    fi
```
We can probably drop it then (at least `$sandbox/bin/${sandboxExecutableName}`, no sure if there might be special use-cases for `/run/wrappers/bin/${sandboxExecutableName}`).

@Profpatsch but unfortunately even without that part it doesn't work when executed from Android Studio (assuming you don't want to live dangerously :wink:):
```
[7646:7646:0918/151945.985651:FATAL:zygote_host_impl_linux.cc(107)] No usable sandbox! Update your kernel or see https://chromium.googlesource.com/chromium/src/+/master/docs/linux_suid_sandbox_development.md for more information on developing with the SUID sandbox. If you want to live dangerously and need an immediate workaround, you can try using --no-sandbox.
```
