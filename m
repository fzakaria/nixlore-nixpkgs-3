From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Tue, 15 Dec 2026 22:16:01 +0000
Message-ID: <602925.rc4937675646@nixpkgs.nixlore.dev>
In-Reply-To: <602925.rc4937308144@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.rc4937308144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4937675646
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beadwork/fix-aarch64-tests.patch b/pkgs/by-name/be/beadwork/fix-aarch64-tests.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 2e08f0c..9cc2920 100644
> +--- a/cmd/bw/upgrade_test.go
> ++++ b/cmd/bw/upgrade_test.go
> +@@ -60,6 +60,7 @@ func TestFindAsset(t *testing.T) {
> + 		TagName: "v1.0.0",
> + 		Assets: []ghAsset{
> + 			{Name: "beadwork_1.0.0_linux_amd64.tar.gz", URL: "https://example.com/linux_amd64.tar.gz"},
> ++			{Name: "beadwork_1.0.0_linux_arm64.tar.gz", URL: "https://example.com/linux_arm64.tar.gz"},

fair, opened a PR https://github.com/jallum/beadwork/pull/155
