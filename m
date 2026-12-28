From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-software-center: fix database fetch and symbolic icons
Date: Mon, 28 Dec 2026 11:53:55 +0000
Message-ID: <608437.patch.84db76a88411@nixpkgs.nixlore.dev>
In-Reply-To: <608437@nixpkgs.nixlore.dev>
References: <608437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608437/commits/84db76a884118d7e358a16a5df5a8e9bebc7215f
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-data-xinux-user-agent.patch           | 184 ++++++++++++++++++
 ...-software-center-dedupe-startup-load.patch |  21 ++
 .../ni/nix-software-center/package.nix        |  15 ++
 .../relm4-icons-grappa-foreground.patch       | 159 +++++++++++++++
 4 files changed, 379 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-software-center/nix-data-xinux-user-agent.patch
 create mode 100644 pkgs/by-name/ni/nix-software-center/nix-software-center-dedupe-startup-load.patch
 create mode 100644 pkgs/by-name/ni/nix-software-center/relm4-icons-grappa-foreground.patch

diff --git a/pkgs/by-name/ni/nix-software-center/nix-data-xinux-user-agent.patch b/pkgs/by-name/ni/nix-software-center/nix-data-xinux-user-agent.patch
new file mode 100644
index 000000000000..bf5f6dc1e451
--- /dev/null
+++ b/pkgs/by-name/ni/nix-software-center/nix-data-xinux-user-agent.patch
@@ -0,0 +1,184 @@
+--- a/src/cache/channel.rs
++++ b/src/cache/channel.rs
+@@ -52,7 +52,7 @@
+             relver, nixosversion
+         );
+         // Download file with reqwest
+-        let client = reqwest::Client::builder().brotli(true).build()?;
++        let client = reqwest::Client::builder().brotli(true).user_agent("nix-software-center/0.5.1").build()?;
+         let resp = client.get(url).send().await;
+         let resp = if let Ok(r) = resp {
+             r
+@@ -80,7 +80,7 @@
+             relver, rev
+         );
+         println!("{}", url);
+-        let resp = reqwest::get(&url).await?;
++        let resp = reqwest::Client::new().get(&url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+         if resp.status().is_success() {
+             let r = resp.bytes().await?;
+             println!("Downloaded");
+@@ -96,7 +96,7 @@
+                 rev
+             );
+             println!("{}", url);
+-            let resp = reqwest::get(&url).await?;
++            let resp = reqwest::Client::new().get(&url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+             if resp.status().is_success() {
+                 let r = resp.bytes().await?;
+                 println!("Downloaded");
+--- a/src/cache/flakes.rs
++++ b/src/cache/flakes.rs
+@@ -55,7 +55,7 @@
+         ver_string.trim(),
+     );
+     // println!("{}", url);
+-    let mut resp = reqwest::get(&url).await?;
++    let mut resp = reqwest::Client::new().get(&url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+     let mut pkgsout: Vec<u8> = Vec::new();
+
+     if resp.status().is_success() {
+@@ -74,7 +74,7 @@
+     } else {
+         url = "https://git.oss.uzinfocom.uz/xinux/database/raw/branch/main/nixos-unstable/nixpkgs.db.br".to_string();
+         debug!("{}", url);
+-        resp = reqwest::get(url).await?;
++        resp = reqwest::Client::new().get(url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+         debug!("response getting latest unstable pkgs: {:?}", resp.status());
+         if resp.status().is_success() {
+             let r = resp.bytes().await?;
+--- a/src/cache/nixos.rs
++++ b/src/cache/nixos.rs
+@@ -45,7 +45,7 @@
+         ver_string.trim(),
+     );
+     // println!("{}", url);
+-    let mut resp = reqwest::get(&url).await?;
++    let mut resp = reqwest::Client::new().get(&url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+     let mut pkgsout: Vec<u8> = Vec::new();
+
+     if resp.status().is_success() {
+@@ -64,7 +64,7 @@
+     } else {
+         url = "https://git.oss.uzinfocom.uz/xinux/database/raw/branch/main/nixos-unstable/nixpkgs.db.br".to_string();
+         debug!("{}", url);
+-        resp = reqwest::get(url).await?;
++        resp = reqwest::Client::new().get(url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+         debug!("response getting latest unstable pkgs: {:?}", resp.status());
+         if resp.status().is_success() {
+             let r = resp.bytes().await?;
+@@ -100,7 +100,7 @@
+
+     let verurl = format!("https://channels.nixos.org/nixos-{}", version);
+     debug!("Checking NixOS version");
+-    let resp = reqwest::blocking::get(&verurl)?;
++    let resp = reqwest::blocking::Client::new().get(&verurl).header("User-Agent", "nix-software-center/0.5.1").send()?;
+     let latestnixosver = if resp.status().is_success() {
+         resp.url()
+             .path_segments()
+@@ -109,7 +109,7 @@
+             .context("Last element not found")?
+             .to_string()
+     } else {
+-        let resp = reqwest::blocking::get("https://channels.nixos.org/nixos-unstable")?;
++        let resp = reqwest::blocking::Client::new().get("https://channels.nixos.org/nixos-unstable").header("User-Agent", "nix-software-center/0.5.1").send()?;
+         if resp.status().is_success() {
+             version = "unstable";
+             resp.url()
+@@ -130,7 +130,7 @@
+     );
+
+     // Download file with reqwest blocking
+-    let client = reqwest::blocking::Client::builder().brotli(true).build()?;
++    let client = reqwest::blocking::Client::builder().brotli(true).user_agent("nix-software-center/0.5.1").build()?;
+     let mut resp = client.get(url).send()?;
+     if resp.status().is_success() {
+         let mut out = File::create(format!("{}/nixosoptions.json", &*CACHEDIR))?;
+--- a/src/cache/nonnixos.rs
++++ b/src/cache/nonnixos.rs
+@@ -19,7 +19,7 @@
+         "https://git.oss.uzinfocom.uz/xinux/database/raw/branch/main/nixos-unstable/nixpkgs.ver",
+     );
+     debug!("Checking nixpkgs version");
+-    let resp = reqwest::get(&verurl).await;
++    let resp = reqwest::Client::new().get(&verurl).header("User-Agent", "nix-software-center/0.5.1").send().await;
+     let resp = if let Ok(r) = resp {
+         r
+     } else {
+@@ -57,7 +57,7 @@
+         "https://git.oss.uzinfocom.uz/xinux/database/raw/branch/main/nixos-unstable/nixpkgs.db.br",
+     );
+     debug!("Downloading nix-data database");
+-    let client = reqwest::Client::builder().brotli(true).build()?;
++    let client = reqwest::Client::builder().brotli(true).user_agent("nix-software-center/0.5.1").build()?;
+     let resp = client.get(url).send().await?;
+     if resp.status().is_success() {
+         debug!("Writing nix-data database");
+--- a/src/cache/profile.rs
++++ b/src/cache/profile.rs
+@@ -156,7 +156,7 @@
+         ver_string.trim(),
+     );
+     // println!("{}", url);
+-    let mut resp = reqwest::get(&url).await?;
++    let mut resp = reqwest::Client::new().get(&url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+     let mut pkgsout: Vec<u8> = Vec::new();
+
+     if resp.status().is_success() {
+@@ -175,7 +175,7 @@
+     } else {
+         url = "https://git.oss.uzinfocom.uz/xinux/database/raw/branch/main/nixos-unstable/nixpkgs.db.br".to_string();
+         debug!("{}", url);
+-        resp = reqwest::get(url).await?;
++        resp = reqwest::Client::new().get(url).header("User-Agent", "nix-software-center/0.5.1").send().await?;
+         debug!(
+             "response getting latest nixpkgs-unstable pkgs: {:?}",
+             resp.status()
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -33,7 +33,7 @@
+
+     let resp = client
+         .get(url)
+-        .header("User-Agent", "rust-reqwest")
++        .header("User-Agent", "nix-software-center/0.5.1")
+         .send()
+         .await?;
+
+@@ -62,7 +62,7 @@
+     // Try release channel first
+     let primary = client
+         .get(url)
+-        .header("User-Agent", "rust-reqwest")
++        .header("User-Agent", "nix-software-center/0.5.1")
+         .send()
+         .await;
+
+@@ -78,7 +78,7 @@
+     // Fallback: nixos-unstable
+     let fallback = client
+         .get(url_unstable)
+-        .header("User-Agent", "rust-reqwest")
++        .header("User-Agent", "nix-software-center/0.5.1")
+         .send()
+         .await?;
+
+--- a/src/utils.rs
++++ b/src/utils.rs
+@@ -79,7 +79,7 @@
+
+     let primary = client
+         .get(url)
+-        .header("User-Agent", "rust-reqwest")
++        .header("User-Agent", "nix-software-center/0.5.1")
+         .send()
+         .await;
+
+@@ -95,7 +95,7 @@
+     // Fallback: nixos-unstable
+     let fallback = client
+         .get(url_unstable)
+-        .header("User-Agent", "rust-reqwest")
++        .header("User-Agent", "nix-software-center/0.5.1")
+         .send()
+         .await?;
diff --git a/pkgs/by-name/ni/nix-software-center/nix-software-center-dedupe-startup-load.patch b/pkgs/by-name/ni/nix-software-center/nix-software-center-dedupe-startup-load.patch
new file mode 100644
index 000000000000..dd4adfe02efe
--- /dev/null
+++ b/pkgs/by-name/ni/nix-software-center/nix-software-center-dedupe-startup-load.patch
@@ -0,0 +1,21 @@
+--- a/src/ui/window.rs
++++ b/src/ui/window.rs
+@@ -1416,14 +1416,16 @@
+                 let selfonline = self.online;
+                 let senderclone = sender.clone();
+                 let loaded = self.loaded;
++                let busy = self.busy;
+
+                 sender.oneshot_command(async move {
+                     info!("AppMsg::CheckNetwork");
+                     let online = check_online().await;
+                     *ONLINE_STATE.write() = online;
+-                    if !loaded {
++                    // Avoid starting a second load while the initial cache load is in progress.
++                    if !loaded && !busy {
+                         senderclone.input(AppMsg::TryLoad);
+-                    } else if online && !selfonline {
++                    } else if loaded && online && !selfonline {
+                         senderclone.input(AppMsg::UpdateDB);
+                     }
+                     AppAsyncMsg::SetNetwork(online)
diff --git a/pkgs/by-name/ni/nix-software-center/package.nix b/pkgs/by-name/ni/nix-software-center/package.nix
index 0bba9dbd8bd1..b7b1b72b7340 100644
--- a/pkgs/by-name/ni/nix-software-center/package.nix
+++ b/pkgs/by-name/ni/nix-software-center/package.nix
@@ -84,6 +84,21 @@ stdenv.mkDerivation (finalAttrs: {
     # appstream 1.2 uses --no-net rather than the upstream --nonet spelling.
     substituteInPlace data/meson.build \
       --replace-fail "--nonet" "--no-net"
+
+    # Avoid starting a second package database download while the initial
+    # cache load is still in progress.
+    patch -p1 < ${./nix-software-center-dedupe-startup-load.patch}
+
+    # Send a User-Agent when fetching the package database, as the upstream
+    # server is behind Anubis and serves an HTML challenge without one.
+    patch -p1 -d "$cargoDepsCopy"/source-registry-0/nix-data-xinux-* \
+      < ${./nix-data-xinux-user-agent.patch}
+
+    # GTK 4.24's Grappa SVG renderer only recolors paths with explicit
+    # gpa:fill/gpa:stroke attributes, while these icons only carry symbolic
+    # CSS classes. Add the missing foreground stroke attribute.
+    patch -p1 -d "$cargoDepsCopy"/source-registry-0/relm4-icons-build-* \
+      < ${./relm4-icons-grappa-foreground.patch}
   '';
 
   preFixup = ''
diff --git a/pkgs/by-name/ni/nix-software-center/relm4-icons-grappa-foreground.patch b/pkgs/by-name/ni/nix-software-center/relm4-icons-grappa-foreground.patch
new file mode 100644
index 000000000000..b5761dfff318
--- /dev/null
+++ b/pkgs/by-name/ni/nix-software-center/relm4-icons-grappa-foreground.patch
@@ -0,0 +1,159 @@
+--- a/icons/icon-development-kit/code-symbolic.svg
++++ b/icons/icon-development-kit/code-symbolic.svg
+@@ -15,5 +15,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/external-link-symbolic.svg
++++ b/icons/icon-development-kit/external-link-symbolic.svg
+@@ -15,5 +15,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/forbidden-symbolic.svg
++++ b/icons/icon-development-kit/forbidden-symbolic.svg
+@@ -9,5 +9,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/issue-symbolic.svg
++++ b/icons/icon-development-kit/issue-symbolic.svg
+@@ -15,5 +15,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/mail-send-symbolic.svg
++++ b/icons/icon-development-kit/mail-send-symbolic.svg
+@@ -15,7 +15,8 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+   <path d='M 5 4 L 8 1 L 11 4 M 8 7 L 8 1'
+         id='path2'
+         stroke-width='2'
+@@ -23,5 +24,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/network-server-symbolic.svg
++++ b/icons/icon-development-kit/network-server-symbolic.svg
+@@ -9,7 +9,8 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+   <path d='M 6 14 L 3 14'
+         id='path1'
+         stroke-width='2'
+@@ -17,7 +18,8 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+   <path d='M 7.99609423 12 L 7.99609423 10'
+         id='path2'
+         stroke-width='2'
+@@ -25,7 +27,8 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+   <path d='M 6.51191902 14 C 6.51191902 14.8218431, 7.1781559 15.488081, 8 15.488081 C 8.82184315 15.488081, 9.48808193 14.8218431, 9.48808193 14 C 9.48808193 13.1781569, 8.82184315 12.51192, 8 12.51192 C 7.1781559 12.51192, 6.51191902 13.1781569, 6.51191902 14 Z'
+         id='path3'
+         stroke-width='1'
+@@ -43,7 +46,8 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+   <path d='M 8 5 L 8.07653904 5 M 5 5 L 5.07653904 5'
+         id='path5'
+         stroke-width='2'
+@@ -51,5 +55,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/people-symbolic.svg
++++ b/icons/icon-development-kit/people-symbolic.svg
+@@ -15,5 +15,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/sad-computer-symbolic.svg
++++ b/icons/icon-development-kit/sad-computer-symbolic.svg
+@@ -25,5 +25,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
+--- a/icons/icon-development-kit/video-camera-symbolic.svg
++++ b/icons/icon-development-kit/video-camera-symbolic.svg
+@@ -15,7 +15,8 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+   <path d='M 5 8.46093845 L 1 5 L 1 12 Z'
+         id='path1'
+         stroke-width='2'
+@@ -23,5 +24,6 @@
+         stroke-linejoin='round'
+         stroke='rgb(0,0,0)'
+         fill='none'
+-        class='foreground-stroke transparent-fill'/>
++        class='foreground-stroke transparent-fill'
++        gpa:stroke='foreground'/>
+ </svg>
+\ No newline at end of file
