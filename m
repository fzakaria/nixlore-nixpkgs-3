From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: fix dconf db installation
Date: Fri, 24 Apr 2020 18:53:38 +0000
Message-ID: <85892.c619185858@nixpkgs.nixlore.dev>
In-Reply-To: <85892@nixpkgs.nixlore.dev>
References: <85892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85892#issuecomment-619185858
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ibus test does not pass, but it didn't pass before either:
before
```
# Start of ibus tests
# MESSAGE: Failed to generate IBusConfig: Configuration daemon is not running.
Bail out! ERROR:ibus-config.c:23:finish_create_config_async_success: assertion failed: (IBUS_IS_CONFIG (config))
FAIL: ibus/ibus-config.test (Child process killed by signal 6)

```
After:
```
# Start of ibus tests
ok 1 /ibus/create-config-async
Bail out! IBUS-FATAL-WARNING: org.freedesktop.IBus.Config.GetValue: GDBus.Error:org.freedesktop.DBus.Error.Failed: Config value [test:v1] does not exist.
FAIL: ibus/ibus-config.test (Child process killed by signal 5)
```
which looks better but not good enough yet...
