From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnirehtet: 2.2.1 -> 2.3
Date: Sun, 16 Sep 2018 21:14:15 +0000
Message-ID: <46735.rc217928062@nixpkgs.nixlore.dev>
In-Reply-To: <46735.patch.950191521821@nixpkgs.nixlore.dev>
References: <46735@nixpkgs.nixlore.dev> <46735.patch.950191521821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46735#discussion_r217928062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gnirehtet/paths.patch b/pkgs/tools/networking/gnirehtet/paths.patch
> @@ -33,3 +33,16 @@ index 4f1be53..96d2e78 100644
> [...]
> +--- gnirehtet.orig/relay-rust/src/adb_monitor.rs
> ++++ gnirehtet/relay-rust/src/adb_monitor.rs
> +@@ -206,7 +206,7 @@ impl AdbMonitor {
> +
> +     fn start_adb_daemon() -> bool {
> +         info!(target: TAG, "Restarting adb daemon");
> +-        match process::Command::new("adb")
> ++        match process::Command::new("@adb@")

Is it not easier and less likely to break to use `makeWrapper` instead and extend the PATH?
