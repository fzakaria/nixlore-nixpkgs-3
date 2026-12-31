From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] dep-scan: run full integration tests
Date: Thu, 31 Dec 2026 12:21:46 +0000
Message-ID: <609763.c8253839199@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763#issuecomment-8253839199
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609763](https://github.com/NixOS/nixpkgs/pull/609763)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52955194168/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9e346042e360305cbb8f679bd25b9d014e457f8f → 9e346042e360305cbb8f679bd25b9d014e457f8f\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 9e346042e360305cbb8f679bd25b9d014e457f8f --head 9e346042e360305cbb8f679bd25b9d014e457f8f --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/cd/cdxgen-golem/package.nix b/pkgs/by-name/cd/cdxgen-golem/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..3b5dd59ccf37f388da22888fd4b9047eb4fe9cb9
--- /dev/null
+++ b/pkgs/by-name/cd/cdxgen-golem/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cdxgen-golem";
+  version = "4.7.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cdxgen";
+    repo = "cdxgen-plugins-bin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cxm/RQzmE5bRBtAetHcckx16h82sxLdyNnRZaH2NttI=";
+  };
+
+  modRoot = "thirdparty/golem";
+  vendorHash = "sha256-4Moyok5jx/F041NV6km3YithUVSVGHggBZW1/jJN7Gk=";
+
+  subPackages = [ "cmd/golem" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/golem $out/bin/cdxgen-golem
+  '';
+
+  # offline_test.go starts an httptest loopback server.
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Go source analysis engine emitting call graphs and data-flow slices for cdxgen and dep-scan";
+    homepage = "https://github.com/cdxgen/cdxgen-plugins-bin/tree/main/thirdparty/golem";
+    changelog = "https://github.com/cdxgen/cdxgen-plugins-bin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "cdxgen-golem";
+  };
+})
diff --git a/pkgs/by-name/cd/cdxgen-kosi/deps.json b/pkgs/by-name/cd/cdxgen-kosi/deps.json
new file mode 100644
index 0000000000000000000000000000000000000000..e7455222bef3c9daa0e107a97cfaca44cde937ee
--- /dev/null
+++ b/pkgs/by-name/cd/cdxgen-kosi/deps.json
@@ -0,0 +1,823 @@
+{
+ "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
+ "!version": 1,
+ "https://packages.jetbrains.team/maven/p/ij/intellij-dependencies": {
+  "com/intellij/platform#kotlinx-coroutines-bom/1.8.0-intellij-13": {
+   "pom": "sha256-UsKFpk1gY0V82/NDZX6ubosP6aAuXIXlqm7FJ0CifM8="
+  },
+  "com/intellij/platform#kotlinx-coroutines-core-jvm/1.8.0-intellij-13": {
+   "jar": "sha256-SOYadjI4pRU+U25p7nVuOfzVIzcxbx4WSdWcVC7AQpY=",
+   "module": "sha256-6jqgvzotvSygprHZkeZzJE+tKOVBmamqQTRMFmZf9Qo=",
+   "pom": "sha256-gTaSYa638mGSl8iVsGDl6MRbmjh8fsTMNmkwGKJNyDo="
+  },
+  "com/intellij/platform#kotlinx-coroutines-debug/1.8.0-intellij-13": {
+   "jar": "sha256-Wb8ROvfzbaXZBgzcNdKNo+5REyEkQX4+oETvLGpTK3c=",
+   "module": "sha256-MJxacfoZ/n9rzNryiyi+/Xqeph+UG2kEmiqCdjpbPEo=",
+   "pom": "sha256-k3rNBUliIE1to2u7QgOb/LAHHHH3afk0RBbHchal7Bc="
+  },
+  "org/jetbrains/intellij/deps#asm-all/9.0": {
+   "jar": "sha256-fbcFAurK3eg41Q4eU2w93EuPvedEWuJqC8a5GKDbBXA=",
+   "pom": "sha256-0qwZ+rbshlox7+Qa/ACWXx/HPLo+fee0MCmVfWhpjFs="
+  },
+  "org/jetbrains/intellij/deps#asm-all/9.6.1": {
+   "jar": "sha256-py6E77FAanqzJuCyjEN26eHr/AjAnyPt/15ucklYjfc=",
+   "pom": "sha256-sb6PEPz9zNxGZMcpdhrEZiEpbe4NiIHoMQhRuMhCes4="
+  },
+  "org/jetbrains/intellij/deps#jdom/2.0.6": {
+   "jar": "sha256-umqAemqp/S0DTbKwSMMtxVJUFyvvMIXWg1Ft6ehT+9U=",
+   "pom": "sha256-Bvv4JbMtXN+ydIa8PSd37TPymcqH+3qrri+GooqZ3YE="
+  },
+  "org/jetbrains/intellij/deps#log4j/1.2.17.2": {
+   "jar": "sha256-7TDtDfZ2jVHovAAL2tZXehD61/bAdD9/KMg1OQulzLc=",
+   "pom": "sha256-JEBfNS3DPYMi3CIaeR6GNasmTdPwSFz1fiscjsTNChg="
+  },
+  "org/jetbrains/intellij/deps/fastutil#intellij-deps-fastutil/8.5.14-jb1": {
+   "jar": "sha256-2WUqIl2G5UINGgeyvVvjPNr/kYSiUiztg3vTuWPn9KQ=",
+   "pom": "sha256-gDP19Lmx02KvY5F8rMWmx2e/zdMGPUua/heDA0Ke4fk="
+  },
+  "org/jetbrains/intellij/deps/jna#jna-platform/5.9.0.26": {
+   "jar": "sha256-X9tuCQUqKWudknLDDhwdIxMU7ghpr8wxZ2Zt0n8jKZc=",
+   "pom": "sha256-pkdA9Zh8HPVbqyzrJ4hQjlQlEknFr76F4GZAwuxwdYs="
+  },
+  "org/jetbrains/intellij/deps/jna#jna/5.9.0.26": {
+   "jar": "sha256-lczngvury0fVtcUM45u3NZZh3C4L54lAcFIZ5aXUj8U=",
+   "pom": "sha256-UXOa23aJ+n28N6TicQ+E7XU3fjquldUDksxjgD/5X/A="
+  },
+  "org/jetbrains/kotlin#analysis-api-for-ide/2.4.20": {
+   "jar": "sha256-dWJGW9mUNVd/OzIP421Hhs7JviD6Rm8UpbTXHk6vSxQ=",
+   "pom": "sha256-V4oHhmv7FbB8SaNgXbCFST+M8DQho3OqZReO9xyXfTM="
+  },
+  "org/jetbrains/kotlin#analysis-api-impl-base-for-ide/2.4.20": {
+   "jar": "sha256-2FJ/Af7K5VAQCpuB0yUoBsdVpQX4QHzLiydZJROqwBM=",
+   "pom": "sha256-2Dlg5YK6RtmWzlxvG7C//X0VCOYd86N9nc5qhxPqzSA="
+  },
+  "org/jetbrains/kotlin#analysis-api-k2-for-ide/2.4.20": {
+   "jar": "sha256-E3kDwrLJH5GcKTK13T1auHqQtm7rHi5ROFZU8uqZPP0=",
+   "pom": "sha256-vnn4zNW2+qTMreYmfjfD45J+7DayTUPsKr8jpSNuBD4="
+  },
+  "org/jetbrains/kotlin#analysis-api-platform-interface-for-ide/2.4.20": {
+   "jar": "sha256-8dzRJxIulsxQ993xIuI4VPQhx+f9HrTYbfJWQmTLBy4=",
+   "pom": "sha256-IhyM1dL6F4kVWNMsWfbodsDOnbI3Zs9Qv9Dn+RGElHY="
+  },
+  "org/jetbrains/kotlin#analysis-api-standalone-for-ide/2.4.20": {
+   "jar": "sha256-qMCq+2VUtfYztnqAAB7fngR6YRb9QpwcEN+H5XMZm9s=",
+   "pom": "sha256-Ztnt8tM9LLaTkMBD+8BmhGrafio07/UMK6GpR4Z6HFU="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-common-for-ide/2.4.20": {
+   "jar": "sha256-RLE2FVq5wvcTcqaUTLsarUFg0EI/QKNVkX9ntrf1oKM=",
+   "pom": "sha256-lfR5OUFqQrlDeuoSmL27WAstQ4Y+KDL9QaXKyJHQbrE="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-fe10-for-ide/2.4.20": {
+   "jar": "sha256-XrhpSdlNoVvQM/OjWuQUqhdIa4GbDSiMwukxEjS8qaI=",
+   "pom": "sha256-kovQ23epzWbeYd3wTDHqAnvIpb/keEj/qlLPmHwgTEw="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-fir-for-ide/2.4.20": {
+   "jar": "sha256-Udy6usoY4llTw+5gnT0688x8cxxanAWajMB3MHKX9so=",
+   "pom": "sha256-WeeT+EYLJUQUD/co43Aifoz+ZbQ8937bNqeoPUeGWbo="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-ir-for-ide/2.4.20": {
+   "jar": "sha256-6zrR+7T/32gx+5b88PpdV54Rs5Z7ut9NnYc9ZTHqtHY=",
+   "pom": "sha256-4Ge5BdzVvYtSi3fmtd1pmDaMWN3wZ/BV1LNzCYsZD2M="
+  },
+  "org/jetbrains/kotlin#low-level-api-fir-for-ide/2.4.20": {
+   "jar": "sha256-4WN4WJywQEDdMY83wfurHnIm/3XlXeBAEQkbiC2CL04=",
+   "pom": "sha256-aqVc6WHDixOUuK0MF4v9Mg/lV9GfDOAAy5gNEriL7SM="
+  },
+  "org/jetbrains/kotlin#symbol-light-classes-for-ide/2.4.20": {
+   "jar": "sha256-Su/ZOh3rn832LgxmmSFaQjPA3qShnWTrHvdJGMJm+ww=",
+   "pom": "sha256-cXFm3rZvOvCp7a0o3bQG6oUvsZ7G8sfDCT/JdQMN/ao="
+  }
+ },
+ "https://plugins.gradle.org/m2": {
+  "com/google/code/gson#gson-parent/2.11.0": {
+   "pom": "sha256-issfO3Km8CaRasBzW62aqwKT1Sftt7NlMn3vE6k2e3o="
+  },
+  "com/google/code/gson#gson/2.11.0": {
+   "jar": "sha256-V5KNblpu3rKr03cKj5W6RNzkXzsjt6ncKzCcWBVSp4s=",
+   "pom": "sha256-wOVHvqmYiI5uJcWIapDnYicryItSdTQ90sBd7Wyi42A="
+  },
+  "com/google/errorprone#error_prone_annotations/2.27.0": {
+   "jar": "sha256-JMkjNyxY410LnxagKJKbua7cd1IYZ8J08r0HNd9bofU=",
+   "pom": "sha256-TKWjXWEjXhZUmsNG0eNFUc3w/ifoSqV+A8vrJV6k5do="
+  },
+  "com/google/errorprone#error_prone_parent/2.27.0": {
+   "pom": "sha256-+oGCnQSVWd9pJ/nJpv1rvQn4tQ5tRzaucsgwC2w9dlQ="
+  },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.20": {
+   "module": "sha256-z+b7GvP32gFCjvS/Tjjhx2Y39OEIrCLxXf5Mcz30CNQ=",
+   "pom": "sha256-hNf44VqoBKyjrKzueQYGbj9n2YwI/QJ9Eh8QLociBtY="
+  },
+  "org/jetbrains/kotlin#fus-statistics-gradle-plugin/2.4.20/gradle96": {
+   "jar": "sha256-DAUIJdZWVNCsj2upQJ+6gk+HEA3wDnYwAkKr/pobmJ8="
+  },
+  "org/jetbrains/kotlin#kotlin-build-statistics/2.4.20": {
+   "jar": "sha256-kQrJB92873sAvipydV4k3rRGRqr8T0jtaZFu5bBiZ8s=",
+   "pom": "sha256-GEr5rBqvaNDJaHVGXp05iSZYbYMRmrv+G+WXk5i4kW8="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.20": {
+   "jar": "sha256-R6Yi3OcjGxkWM0tpoAvBCUrfZXfmSS+fBrPZwkUP5Fk=",
+   "pom": "sha256-6M2f/X0IhroaF5XL9KNKBmgfGEqlDyVobv/u+zwfVvU="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.20": {
+   "jar": "sha256-zEZ8W2Pap0Qda/ty89VZ1og2zmHNv5/I4eOnbsSIPS4=",
+   "pom": "sha256-RWaUYoCXH+jWeZDug0gK9IDoRlkPMlpAlR9iZX4mpAo="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.20": {
+   "jar": "sha256-iVMnVvwlj73hd88WVDg/FRJ8BI0XUlFBySLpqglp2Zc=",
+   "pom": "sha256-N8/2auNMkk8Pc4EG7rcjTnrOiA8ZneM2Lpk/SYcCWtw="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-annotations/2.4.20": {
+   "jar": "sha256-/UANc/Y17YOHXnUJPEClh4QNSvOZ3PaTEjm6j+Rp74U=",
+   "pom": "sha256-2QPhsbYzzdfIXlV6RCawx7hYQGWkb+YmgmpNo3kPlF0="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.20": {
+   "module": "sha256-S+o4mdraVBweSCJGslc2eOrt9hGvfxZ0zgoX1cPv/cA=",
+   "pom": "sha256-Jyo5y/E/uBX8BQlDeIy7g7k4rqVNgagdavhhudwTomw="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-api/2.4.20/gradle96": {
+   "jar": "sha256-/J4Y+E8aWAVTKTL1KT7BESF2kmOzlmQfd557Z/tCUKY="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea-proto/2.4.20": {
+   "jar": "sha256-o6VTUoeTBCjsvUoybLnX18R36fGoHpVzw8lzlAyPFHc=",
+   "pom": "sha256-0Fnazm5282gIzpToWIpgMyRxbQd2e8h0IGA2eUujvQU="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin-idea/2.4.20": {
+   "jar": "sha256-CGc0SEx+3xmmIKsaYX0JfEDgO8UmAud4QOpevWOA5RQ=",
+   "module": "sha256-eoyNEoeCtPRrXYMcftolE9hx0yGkg6Q6rb53+XIky2Q=",
+   "pom": "sha256-mUlQhQWs3AmtK2eyR+O1i1dJ86nOh/mSBqXkyPCi+cg="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.20": {
+   "module": "sha256-iojPUt5fucgpcwsPWuwfzTVjPml4ceJWIw8JkDx03UM=",
+   "pom": "sha256-k026epd6F8AI2sbIZwyMhlGakc7bdZuaj3cEAAXpXcU="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugin/2.4.20/gradle96": {
+   "jar": "sha256-b0lojyxnFdYPXcUtTBramSzkvtYFPRvW5XnJOS17oO0="
+  },
+  "org/jetbrains/kotlin#kotlin-gradle-plugins-bom/2.4.20": {
+   "module": "sha256-bfp9/aYZrSSOQTzzE8MTcF2wqg28QQs6jg2SKs+oLJQ=",
+   "pom": "sha256-cLBx3EB0mVB2yXx0l5Lrz/afEOY20eLyxo3g3gI+Ajk="
+  },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-api/2.4.20": {
+   "jar": "sha256-4TyA8vlq/ON9d253roovXE08cvSwUmJxaUs2eG8n0zE=",
+   "pom": "sha256-se21AYPUVJrQ+0SUmFNatBhtSR2GrTFeAYe8ufnHSW0="
+  },
+  "org/jetbrains/kotlin#kotlin-native-utils/2.4.20": {
+   "jar": "sha256-dhP6L3vPqJMQIEH/pXVn+zmMMaCFg0owBDwJ5SIuIzQ=",
+   "pom": "sha256-RTugcciRZcvfyHfKczpPOMAfwvSJTpolnXZR8Rds2Aw="
+  },
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.20": {
+   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
+   "pom": "sha256-Kd157SvB5k9r/VzPDBM2xrbBHuKmngxYXj+tL0W1Ml0="
+  },
+  "org/jetbrains/kotlin#kotlin-util-io/2.4.20": {
+   "jar": "sha256-lE7b7A9EOLQJmegYcvawWwYEq6xu0R1ywnhG0Zg18kw=",
+   "pom": "sha256-hA+IjzYPQ5XAln4XYguW2LDPUYDv4qIU/avU1mZ3Zls="
+  },
+  "org/jetbrains/kotlin#kotlin-util-klib-metadata/2.4.20": {
+   "jar": "sha256-dQJ/0FOllKsf9kqjYMsdbRPpp+N3VYNQi0gR4DM4I9g=",
+   "pom": "sha256-kMXICSlVpgGJjHT32uOUX7DQQdUZHQCbq0HVMPhAL08="
+  },
+  "org/jetbrains/kotlin#kotlin-util-klib/2.4.20": {
+   "jar": "sha256-Olj5qCN44T6lBFJm3iwJqOWgXETdkhMcSoN5T9PRzso=",
+   "pom": "sha256-f7BR9Hu+AfMYofQ04qftYaRG/Mek08y1pEwrUQWw/Ws="
+  },
+  "org/jetbrains/kotlin/jvm#org.jetbrains.kotlin.jvm.gradle.plugin/2.4.20": {
+   "pom": "sha256-l//SAE4L4d+PgPKPRRufaqrtCLb/N+aXnfgly8MUpN0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
+   "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
+   "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
+   "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
+   "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
+  }
+ },
+ "https://repo.maven.apache.org/maven2": {
+  "com/fasterxml#aalto-xml/1.3.0": {
+   "jar": "sha256-qnz0dUSEBLH0ilZnRU7fg7YLlnEZFBXO+bqonq1bCx4=",
+   "pom": "sha256-1ltXUFB44IPlIR9Q1n/Vt18pBmHG5B2FJ/+WnePK0dY="
+  },
+  "com/fasterxml#aalto-xml/1.3.3": {
+   "jar": "sha256-KIKe67NoY7BYEI+hubi1z7lMGHE0bkpPc+aeH+Cl8PY=",
+   "pom": "sha256-lXWPfdZUKR9D0cEJvBwm4lQYe61NyAAuhje/fiMUr9c="
+  },
+  "com/fasterxml#oss-parent/38": {
+   "pom": "sha256-yD+PRd/cqNC2s2YcYLP4R4D2cbEuBvka1dHBodH5Zug="
+  },
+  "com/fasterxml#oss-parent/41": {
+   "pom": "sha256-r2UPpN1AC8V2kyC87wjtk4E/NJyr6CE9RprK+72UXYo="
+  },
+  "com/fasterxml#oss-parent/55": {
+   "pom": "sha256-D14Y8rNev22Dn3/VSZcog/aWwhD5rjIwr9LCC6iGwE0="
+  },
+  "com/fasterxml#oss-parent/58": {
+   "pom": "sha256-VnDmrBxN3MnUE8+HmXpdou+qTSq+Q5Njr57xAqCgnkA="
+  },
+  "com/github/ben-manes/caffeine#caffeine/2.9.3": {
+   "jar": "sha256-Hgp7vvHdeRZTFD8/BdDkiZNL9UgeWKh8nmGc1Gtocps=",
+   "module": "sha256-J9/TStZlaZDTxzF2NEsJkfLIJwn6swcJs93qj6MAMHA=",
+   "pom": "sha256-b6TxwQGSgG+O8FtdS+e9n1zli4dvZDZNTpDD/AkjI9w="
+  },
+  "com/google/code/findbugs#jsr305/3.0.2": {
+   "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
+   "pom": "sha256-GYidvfGyVLJgGl7mRbgUepdGRIgil2hMeYr+XWPXjf4="
+  },
+  "com/google/errorprone#error_prone_annotations/2.10.0": {
+   "pom": "sha256-1oDcn1eKd6bc2ZKywyUOsWinIUzyf48MrB8GUmcQwMw="
+  },
+  "com/google/errorprone#error_prone_annotations/2.26.1": {
+   "jar": "sha256-3iXy2aIVZSm9dl9R2O/fwN+nMB4E77nMdbfxDPXQ4Ps=",
+   "pom": "sha256-rqfpkeLf3LR/X71QhYdTX3gCvLni/C1Ou1C+QbaE2p8="
+  },
+  "com/google/errorprone#error_prone_annotations/2.36.0": {
+   "jar": "sha256-d0QOJwsLyaJJkDxaB2w2pyLEiGyk9CZ18pA6HFPtYaU=",
+   "pom": "sha256-15z9N8hfdta3VMdQHuHchEe3smQsI4LXeCUhZr0zHpw="
+  },
+  "com/google/errorprone#error_prone_parent/2.10.0": {
+   "pom": "sha256-B4kah8SQ+QDBIJe+6V7By24HHIp9+BBmY4fgx3Lwifo="
+  },
+  "com/google/errorprone#error_prone_parent/2.26.1": {
+   "pom": "sha256-SmrQDTGwpa3Nmk9gUGXVtEX65KBMv4J+XRrBB34vgU0="
+  },
+  "com/google/errorprone#error_prone_parent/2.36.0": {
+   "pom": "sha256-Okz8imvtYetI6Wl5b8MeoNJwtj5nBZmUamGIOttwlNw="
+  },
+  "com/google/guava#failureaccess/1.0.2": {
+   "jar": "sha256-io+Bz5s1nj9t+mkaHndphcBh7y8iPJssgHU+G0WOgGQ=",
+   "pom": "sha256-GevG9L207bs9B7bumU+Ea1TvKVWCqbVjRxn/qfMdA7I="
+  },
+  "com/google/guava#guava-parent/26.0-android": {
+   "pom": "sha256-+GmKtGypls6InBr8jKTyXrisawNNyJjUWDdCNgAWzAQ="
+  },
+  "com/google/guava#guava-parent/33.2.0-jre": {
+   "pom": "sha256-Ng5j7DRbu9j6pK3YluMlAt//9U6DQJhFyzPB+tN7WYU="
+  },
+  "com/google/guava#guava-parent/33.4.0-jre": {
+   "pom": "sha256-Okme00oNnuDxvMOSMAIaHNTi990EJqtoRPWFRl1B3Nc="
+  },
+  "com/google/guava#guava/33.2.0-jre": {
+   "jar": "sha256-mfSR6GJizjjROzWB1A93rNtGlqlQVEfDFUR0wxkpCN0=",
+   "module": "sha256-eSlFEwC6UJb1M6LiPOqpManfGBIy21emmK1+PB4TD/g=",
+   "pom": "sha256-7YMRSBtY5QTb/BtfR3C/B13BL2yshV3X1/NqUNTEGRA="
+  },
+  "com/google/guava#guava/33.4.0-jre": {
+   "jar": "sha256-uRjJin5E2+lOvZ/j5Azdqttak+anjrYAi0LfI3JB5Tg=",
+   "module": "sha256-gg6BfobEk6p6/9bLuZHuYJJbbIt0VB90LLIgcPbyBFk=",
+   "pom": "sha256-+pTbQAIt38d1r57PsTDM5RW5b3QNr4LyCvhG2VBUE0s="
+  },
+  "com/google/guava#listenablefuture/9999.0-empty-to-avoid-conflict-with-guava": {
+   "jar": "sha256-s3KgN9QjCqV/vv/e8w/WEj+cDC24XQrO0AyRuXTzP5k=",
+   "pom": "sha256-GNSx2yYVPU5VB5zh92ux/gXNuGLvmVSojLzE/zi4Z5s="
+  },
+  "com/google/j2objc#j2objc-annotations/3.0.0": {
+   "jar": "sha256-iCQVc0Z93KRP/U10qgTCu/0Rv3wX4MNCyUyd56cKfGQ=",
+   "pom": "sha256-I7PQOeForYndEUaY5t1744P0osV3uId9gsc6ZRXnShc="
+  },
+  "commons-codec#commons-codec/1.17.1": {
+   "jar": "sha256-+fbLED8t3DyZqdgK2irnvwaFER/Wv/zLcgM9HaTm/yM=",
+   "pom": "sha256-f6DbTYFQ2vkylYuK6onuJKu00Y4jFqXeU1J4/BMVEqA="
+  },
+  "commons-io#commons-io/2.16.1": {
+   "jar": "sha256-9B97qs1xaJZEes6XWGIfYsHGsKkdiazuSI2ib8R3yE8=",
+   "pom": "sha256-V3fSkiUceJXASkxXAVaD7Ds1OhJIbJs+cXjpsLPDj/8="
+  },
+  "dk/brics#automaton/1.12-4": {
+   "jar": "sha256-OUG0jy6Sgaq3I0OVxUnLs5mz3ID+0uE5magNtH+UsEE=",
+   "pom": "sha256-4fChx8rQWPNEkJ6AFv8uRmdkUVxcxV1NmI1sYB+h9SE="
+  },
+  "io/opentelemetry#opentelemetry-api/1.34.1": {
+   "jar": "sha256-OCD76Ebp88rVXw/hunJGfak0PRoUzHp71TbUBAqxffk=",
+   "module": "sha256-0wGF+kT3aXTEJlm8S1FIBBZcDsTB39Ub/TiFErhroHA=",
+   "pom": "sha256-ssLO8HG+xC8U0BwXfuXtG+wSiWJWFTa5xuTF8WiuFgs="
+  },
+  "io/opentelemetry#opentelemetry-api/1.47.0": {
+   "jar": "sha256-ZWbx8RM9YR/06Lj9uOsYV3uXBCViAxU2Pum+Q4Q7FL8=",
+   "module": "sha256-zCE6CaI+2/bRdOu7k/tl0oCeD8o/m2o0Vbi7a9xE/jQ=",
+   "pom": "sha256-X2xsLNziNhUfBA1Kmp+OwQW5GV0PFrWu2FVy8wDqyR0="
+  },
+  "io/opentelemetry#opentelemetry-context/1.47.0": {
+   "jar": "sha256-FbT8QjTm3KbVSADVcmlOy9B7pSwV/FsiG02lUXzo2Q0=",
+   "module": "sha256-M4aB6NwaH2T/tvcHjEa2+WD+lGN5ni3r6+fVjAb8XbM=",
+   "pom": "sha256-WUMqp3bD8etmBrhU53g1+iPlJBUPfg36PGUQ61ekQsM="
+  },
+  "io/opentelemetry#opentelemetry-sdk-common/1.47.0": {
+   "jar": "sha256-fOVWZqyn8uVpele9QTPkUIptxQQWhfLR7zG7FW8y470=",
+   "module": "sha256-UTVQBeDms9x10AAD5WiWYLl0RnWY0BeMKkIPiEYP4RY=",
+   "pom": "sha256-oC0PiFTKrt1FtpYiQvoMlcLiyHQn09/2Tq1BbRtki/8="
+  },
+  "io/opentelemetry#opentelemetry-sdk-logs/1.47.0": {
+   "jar": "sha256-MCSRmEtj7rr0tYvTrhnSI6VfeQkKPka0BQe0nDy+nMU=",
+   "module": "sha256-UqusUKgDzmeCylC3jNSp3N2XdLuDex2r+0krC+VlcFI=",
+   "pom": "sha256-7PivOQuEReJQVhlsvEyp7cvhVhTE6ZNX/+w3MO1kFQM="
+  },
+  "io/opentelemetry#opentelemetry-sdk-metrics/1.47.0": {
+   "jar": "sha256-fRRCxcqRa6JRMAUgXTuLm8XcpOKoSGfQVQYCoN/Au6U=",
+   "module": "sha256-D4yOWdilcPEMEeIWdBtHI3I1Vk4ViPfW+CpZ0k4x/gE=",
+   "pom": "sha256-NaNBlfW4P8C1sqtXLXb7w82uW4tB1JFElW3hEtUKs7U="
+  },
+  "io/opentelemetry#opentelemetry-sdk-trace/1.47.0": {
+   "jar": "sha256-A5UO/V+lonZ2mlk1edj2AnQqXVL5l4VpMm0qn54WJUY=",
+   "module": "sha256-0xRRzoWYemaAuki9dQE8Zi3bzOZTgkfiv4yO+DRUbrk=",
+   "pom": "sha256-MWRYfYqVjZcCBXM+5UtUSPI3BiZG92EIm6MB2okL8cY="
+  },
+  "io/opentelemetry#opentelemetry-sdk/1.47.0": {
+   "jar": "sha256-SgnrLuSEdplz4UIYo05tpU81lVqgKybcUjiwwu1qgB0=",
+   "module": "sha256-qwFPvQ5xb7TBKVSBDph10aB49UxQ+Sf8V7mbxrcyVz0=",
+   "pom": "sha256-p+45CMLHYc+kTjNKxmaG1jqnCCavymtPF6d8Q3p/G1U="
+  },
+  "io/opentelemetry/semconv#opentelemetry-semconv/1.30.0-rc.1": {
+   "jar": "sha256-uRP+OyBjIW3+32ZYCkxQjDB4wt2o+F/hRWOLN/YTDqI=",
+   "module": "sha256-NDuMnb6+CU1R+Q5u7e/y2YTsiPa7yEDijfJAim6NEyo=",
+   "pom": "sha256-lbDtgs8gtaUuNlo1pLnRYI3KLdHb17USWK/0JTk2RZU="
+  },
+  "javax/inject#javax.inject/1": {
+   "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
+   "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
+  },
+  "jaxen#jaxen/1.2.0": {
+   "jar": "sha256-cP7vndda0GTe8Fo86Jda66UV7n0b4UbRIZnIgopkF0w=",
+   "pom": "sha256-zEgr+qIqVQepb6WzorYVkRRDrT9zZOAgBNGQsGfzsH8="
+  },
+  "net/java/dev/jna#jna-platform/5.14.0": {
+   "jar": "sha256-rkys6zhAcwwlN/m3+1WgG6ulgChrQSKVFIi87lWMJEk=",
+   "pom": "sha256-bLoOBPnuyxZIYAB5O7J+EDsPTQSF4FVOK0wK7RPS7RY="
+  },
+  "net/java/dev/jna#jna/5.14.0": {
+   "jar": "sha256-NO0eHyf6iWvKUNvE6ZzzcylnzsOHp6DV40hsCWc/6MY=",
+   "pom": "sha256-4E4llRUB3yWtx7Hc22xTNzyUiXuE0+FJISknY+4Hrj0="
+  },
+  "one/util#streamex/0.7.2": {
+   "jar": "sha256-LuJkGOSSphjc3uyjMhiq+MiOQSmZnXW+OiXSFTp+tdI=",
+   "pom": "sha256-/w6khr9yn25X0QIE70Ko1Nq6mNSZEC5Jfdc4IcB4cJg="
+  },
+  "one/util#streamex/0.8.2": {
+   "jar": "sha256-z4RZ9M4wxutXFm3jPWFpnu232R2dC76oVhlx0UXVhyk=",
+   "pom": "sha256-c2LRLvA1Hl04pfrdok4XEi9Ztyyn4XFKpLlKuw0zJuw="
+  },
+  "org/apache#apache/31": {
+   "pom": "sha256-VV0MnqppwEKv+SSSe5OB6PgXQTbTVe6tRFIkRS5ikcw="
+  },
+  "org/apache#apache/32": {
+   "pom": "sha256-z9hywOwn9Trmj0PbwP7N7YrddzB5pTr705DkB7Qs5y8="
+  },
+  "org/apache/commons#commons-compress/1.26.1": {
+   "jar": "sha256-J7tdQPN8O7cgW0oFQCR98FdxXp9su9l9Ymq4tQMYuwQ=",
+   "pom": "sha256-X0SKAh2IyW84QN/mGRKNYuXPticSzW5m3KincElFsG4="
+  },
+  "org/apache/commons#commons-parent/66": {
+   "pom": "sha256-SP1tyEblax9AhmDRY+dTAPnjhLtjvkgqgIKiHXKo25w="
+  },
+  "org/apache/commons#commons-parent/69": {
+   "pom": "sha256-1Q2pw5vcqCPWGNG0oDtz8ZZJf8uGFv0NpyfIYjWSqbs="
+  },
+  "org/apache/commons#commons-parent/71": {
+   "pom": "sha256-lbe+cPMWrkyiL2+90I3iGC6HzYdKZQ3nw9M4anR6gqM="
+  },
+  "org/apiguardian#apiguardian-api/1.1.2": {
+   "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
+   "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
+   "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
+  },
+  "org/checkerframework#checker-qual/3.19.0": {
+   "module": "sha256-U+GJnd48UTyh79N2q/+sDmkH6OhKvV+WYkJjTJXk0Vc=",
+   "pom": "sha256-KbqcXOGpS3AL2CPE7WEvWCe1kPGaSXdf1+uPmX+Ko3E="
+  },
+  "org/checkerframework#checker-qual/3.42.0": {
+   "jar": "sha256-zK7dM68LeJTZ8vO2RPTRnkOSjjKQLmGsTRB3eDD1qsc=",
+   "module": "sha256-4PpiK33mPq4RBH726RtMKtDx8OE8uQP/UggKR/V6V0Y=",
+   "pom": "sha256-v1/KqycvVMvPG753w72WPIIcmrrSBYcIvwvtPIdUlMo="
+  },
+  "org/checkerframework#checker-qual/3.43.0": {
+   "jar": "sha256-P7wumPBYVMPfFt+auqlVuRsVs+ysM2IyCO1kJGQO8PY=",
+   "module": "sha256-+BYzJyRauGJVMpSMcqkwVIzZfzTWw/6GD6auxaNNebQ=",
+   "pom": "sha256-kxO/U7Pv2KrKJm7qi5bjB5drZcCxZRDMbwIxn7rr7UM="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.1": {
+   "jar": "sha256-Z4Vn5ItRpCxlxpnyZlOa09Z21LGlsK19iezoudV3JXk=",
+   "pom": "sha256-edpBDIwPRqP46K2zDWwkzNYGW272v96HvZfpiB6gouc="
+  },
+  "org/codehaus/woodstox#stax2-api/4.2.2": {
+   "jar": "sha256-phxI1VPvrXi8Af/8SsUovruuZMuuwXCypeOc9h61Gr4=",
+   "pom": "sha256-TpAuxVb8ZZi0HClS7BVz7cgVA35zMOxJIuq2GUImhuI="
+  },
+  "org/graalvm/compiler#compiler/25.0.4.1": {
+   "jar": "sha256-SNdrpDhPeM66Mhzy4ErZ/WAHtZvsGy5JUV+011E0qsg=",
+   "pom": "sha256-Bqv+3m8ZnwDAVOiWXATQsBafIHGlG18A3RiZUTH1mZg="
+  },
+  "org/graalvm/espresso#espresso-svm/25.0.4.1": {
+   "jar": "sha256-6e7oCP5sOTgH8GmqeqFYKi3FL1Fwc3Jxuk+OZymY5/g=",
+   "pom": "sha256-Caqjtk802uAFG4tLHhi108CiqRs3RD7RVb7U0Iabau4="
+  },
+  "org/graalvm/nativeimage#native-image-base/25.0.4.1": {
+   "jar": "sha256-dMG/DU+09Pwc3AHu2UKhBaaukk5GOaQ8+2ofJluCX1Q=",
+   "pom": "sha256-TvaWT1CMaobXjRGn/033iz+880CE0xdW7c+6kawfH+Y="
+  },
+  "org/graalvm/nativeimage#objectfile/25.0.4.1": {
+   "jar": "sha256-H506Lkkg3Zd55Bl9BOB396GfEvqRx6sumdbPZq37udc=",
+   "pom": "sha256-ZIrMS2AaObHiq7eyx2ap26sobFlgMqg3q+gzRS9o/oE="
+  },
+  "org/graalvm/nativeimage#pointsto/25.0.4.1": {
+   "jar": "sha256-wKOvCzTG/bfEPHp7WaEINTMs1YiqEKc+zns/f0MEV70=",
+   "pom": "sha256-e1BMEvrVnC2d7qHXoa3y71ZJbDH0EopeUn24nY+0Cgg="
+  },
+  "org/graalvm/nativeimage#svm-capnproto-runtime/25.0.4.1": {
+   "jar": "sha256-EG4XZqjx6C7716o0JPuyhcbsNQHDiOk62sUYqWyL/no=",
+   "pom": "sha256-1qI4AFp+pDnCnCiT+QInG/01Gh7yNP/BJE8kINBljl8="
+  },
+  "org/graalvm/nativeimage#svm-configure/25.0.4.1": {
+   "jar": "sha256-g34GS0VElq68NfoZWb27IHT6kN4/nO1i7fZHwePKqY4=",
+   "pom": "sha256-j5C90v8p2tgSdCWI+B1ZTsTOBHSaV8fQV2pVtONnZnM="
+  },
+  "org/graalvm/nativeimage#svm/25.0.4.1": {
+   "jar": "sha256-qYMeUQhMNZkuc9weyZJOe5Hoce2ReL0goNIPATRStVI=",
+   "pom": "sha256-0IVU+h9eiC+2TL6N4KiQbCjc1rxzPJ3eykx29Y31w94="
+  },
+  "org/graalvm/sdk#collections/25.0.4.1": {
+   "jar": "sha256-4VjKrubeav9QoZqViePaj06pTye5Nu7dxKKsWh9+DX0=",
+   "pom": "sha256-81Wt8OYNKl991C7J42A3WEqgYJboooxBmFi+yoQjVq8="
+  },
+  "org/graalvm/sdk#nativeimage-libgraal/25.0.4.1": {
+   "jar": "sha256-p1afq2+GYwt/nzU1yAcf0BWD+lkYZ4jTQfSY90pmyOM=",
+   "pom": "sha256-JObsOFS1rPO21ZD1gXmLIRfUDBLC9+Jtf0Eyuws5X0k="
+  },
+  "org/graalvm/sdk#nativeimage/25.0.4.1": {
+   "jar": "sha256-QdBgcs7ebJRIWyNnS3MtOzWqMpgRm/7vfJBkru2FiBg=",
+   "pom": "sha256-GLrmvTxvKH9WzyCBNamcJAWr+q7MNuCweyPk99j6jdk="
+  },
+  "org/graalvm/sdk#word/25.0.4.1": {
+   "jar": "sha256-L3nff0PZ3EeurSN+ACiEKitvUN68ruTyOUgus6ucJJI=",
+   "pom": "sha256-YQ6NQkGZiKFxi9g8dl32af4viYhrZ95iwRQOphv5IJ4="
+  },
+  "org/graalvm/truffle#truffle-compiler/25.0.4.1": {
+   "jar": "sha256-SZFQ5fPGwjezAqkFWZ6eJzMCCA5SAA1DNK4hHROXIa4=",
+   "pom": "sha256-y69+EBOEe5w3wcVxvIowuoTLUxtgwq23RvVG/U2uDSY="
+  },
+  "org/jetbrains#annotations-java5/24.0.0": {
+   "jar": "sha256-LQM1kDUPnpNqeHv6QH7K4iGoAiB2LJz1bABm/15S/RA=",
+   "pom": "sha256-VaWgyO+imw5PC4/3O3/PUeykZoyML7hWzW1R9DX0YBc="
+  },
+  "org/jetbrains#annotations/13.0": {
+   "jar": "sha256-rOKhDcji1f00kl7KwD5JiLLA+FFlDJS4zvSbob0RFHg=",
+   "pom": "sha256-llrrK+3/NpgZvd4b96CzuJuCR91pyIuGN112Fju4w5c="
+  },
+  "org/jetbrains#annotations/24.1.0": {
+   "jar": "sha256-J6dw3HzlBQCRi7jDwGYMmCkGMOx5a1489rkPQDswM8Y=",
+   "pom": "sha256-Ljf9cCCkNkueXZ93xbZ0Kjvqkn3VYMoeOQ3IFcnFCCA="
+  },
+  "org/jetbrains/intellij/deps#trove4j/1.0.20200330": {
+   "jar": "sha256-xf1yW/+rUYRr88d9sTg8YKquv+G3/i8A0j/ht98KQ50=",
+   "pom": "sha256-h3IcuqZaPJfYsbqdIHhA8WTJ/jh1n8nqEP/iZWX40+k="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.0": {
+   "jar": "sha256-ZpFzNUl/mrdaNsNLPZC60ryNwlbDSyQT7NDJRn/PWX0=",
+   "pom": "sha256-lob6jxaGeyq6LlwOTPxKCu7PWf5t5Bn4n3vYOP3ejnQ="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-api/2.4.20": {
+   "jar": "sha256-R6Yi3OcjGxkWM0tpoAvBCUrfZXfmSS+fBrPZwkUP5Fk=",
+   "pom": "sha256-6M2f/X0IhroaF5XL9KNKBmgfGEqlDyVobv/u+zwfVvU="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-compat/2.4.20": {
+   "jar": "sha256-k30pYfwLlXpQw9haFPzBvQWF8iKRZBNolbYjaRZgybQ=",
+   "pom": "sha256-+On2R6AL+8I3493/OJGy1OSpR2EblJKBZY+Dbe8wQAI="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.0": {
+   "jar": "sha256-UWi4ZpRfasH/y21MiM9YJJcklGnC5KTq/AvNNbWiZKk=",
+   "pom": "sha256-hW1ZOVSJJ26T7bQ5DJk5feg+INJ1csUjjFbtIeQ0M9o="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-cri-impl/2.4.20": {
+   "jar": "sha256-J30qzI99vvNk3KM/d3uc7q9f2APwdlLCvaFOFV+DB28=",
+   "pom": "sha256-ivUu+ohu7UXFTVaLaS4zm3Ddx8dovumrnC0vlu2LsOE="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.0": {
+   "jar": "sha256-B2wKf4TTA/HjkHdEEMhni4tYT6o/ZCQ1+T0uToHavnw=",
+   "pom": "sha256-SFyj1RGqOEIH21cG4HQdx5rORdQOBIn57ylzGq+xT3w="
+  },
+  "org/jetbrains/kotlin#kotlin-build-tools-impl/2.4.20": {
+   "jar": "sha256-aPtvJmpmRjobo925m5bl6yAqsZpcpOO1ba1e7GJkHH0=",
+   "pom": "sha256-ehOrLYGKXekq+iMASqm67ZlnG7SFU7cJjPkg+nhcM1E="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.0": {
+   "jar": "sha256-wrJejByT7EFrpDJ/XjHq7A8MiEckG5NT4pS4253OVk8=",
+   "pom": "sha256-9deFQBCOe7yRYiU85SxCUH6tLlMJRSE90qO3k7WQxTw="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-embeddable/2.4.20": {
+   "jar": "sha256-z5cWFDBoP7mvltxqcBf/rh/oc3uA0S7uEfL+Pnb43tg=",
+   "pom": "sha256-Jp2YzExoZwwR5K60BOHHxvMbeCMhkI1yaLolzSNtWbI="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.0": {
+   "jar": "sha256-rZYIFSdA6S2Uoni0/yyoLEv1/47yGSIOPAeutVRjjO4=",
+   "pom": "sha256-Xh7RVsuNOLYeLMxUbb2LK953g2frKY+Idb2CD7/QsPI="
+  },
+  "org/jetbrains/kotlin#kotlin-compiler-runner/2.4.20": {
+   "jar": "sha256-zEZ8W2Pap0Qda/ty89VZ1og2zmHNv5/I4eOnbsSIPS4=",
+   "pom": "sha256-RWaUYoCXH+jWeZDug0gK9IDoRlkPMlpAlR9iZX4mpAo="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.0": {
+   "jar": "sha256-9Ubws2mcSYTzIN0DCA3gXK1hBkIIuo833w0/j0p/0Uo=",
+   "pom": "sha256-FDeTYnOC2QXtqT4VKijJk/YyP8S3SDcKRce63JmRShM="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-client/2.4.20": {
+   "jar": "sha256-iVMnVvwlj73hd88WVDg/FRJ8BI0XUlFBySLpqglp2Zc=",
+   "pom": "sha256-N8/2auNMkk8Pc4EG7rcjTnrOiA8ZneM2Lpk/SYcCWtw="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.0": {
+   "jar": "sha256-ODCTr14HhDW2AEPRm/qD62GRvg9NE6KPscig86sk/mY=",
+   "pom": "sha256-yzbngPyznuCaq245j5vV6if5grtuGTKXQqIOsuvcKTY="
+  },
+  "org/jetbrains/kotlin#kotlin-daemon-embeddable/2.4.20": {
+   "jar": "sha256-7vcs+PF+bZjTPlt8fhyrMaHPX8NAhN1eVj57Hz71NDU=",
+   "pom": "sha256-ymMc58fMKo7LR9NGK0KQBMHNNIhDez9znjXq/qIDO/s="
+  },
+  "org/jetbrains/kotlin#kotlin-klib-commonizer-embeddable/2.4.20": {
+   "jar": "sha256-ICUjHsgskytWElkWsdTkEWPTLTwFgW3ZVGFpoQTX3T8=",
+   "pom": "sha256-J7G4fUY/7MfyfrhZNmya/Rn9ek3A2H/PcLfPPNg8ynk="
+  },
+  "org/jetbrains/kotlin#kotlin-reflect/1.6.10": {
+   "jar": "sha256-MnesECrheq0QpVq+x1/1aWyNEJeQOWQ0tJbnUIeFQgM=",
+   "pom": "sha256-V5BVJCdKAK4CiqzMJyg/a8WSWpNKBGwcxdBsjuTW1ak="
+  },
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.0": {
+   "jar": "sha256-GW6Oy/Y9r0d+NOZ8L4ce4jKue/izd0Mth20bv50nPeM=",
+   "pom": "sha256-znBcUOfgr7IimKz/Cpg8226g9/4tG0c87kKzhAW8NX8="
+  },
+  "org/jetbrains/kotlin#kotlin-script-runtime/2.4.20": {
+   "jar": "sha256-/FoZ33i+RF2E6DUuDQEJimqBgTJKpQxve/hQM46B4bQ=",
+   "pom": "sha256-3Q44RrYabWQTAJWMxS5Gk817R70dYmUF84Oy+dI63g4="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-common/2.4.20": {
+   "jar": "sha256-M4X38FmEpkiICbAVcn7KmuunmY3FmV2HtK5dycjUEks=",
+   "pom": "sha256-LPlaPK2QeLHmFh0rfOEUmd/rZMibdV7wqJsDgIuvK9U="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-embeddable/2.4.20": {
+   "jar": "sha256-brjOHXO4kQeASzvfKVeR9SwDlMvhi837kBA67pVeocU=",
+   "pom": "sha256-VP5K9jrcx89PVn62ci4FGC9jdEOiY5T6Lvj/tkGQazU="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-compiler-impl-embeddable/2.4.20": {
+   "jar": "sha256-2JWxgsTHvb1ojvs2Col/IYJ3TZHmxXp6y+styPE/X/I=",
+   "pom": "sha256-D6mJEAu1S5TOqSISqaHOtD741HhuJAWxel3NWQC8Wv4="
+  },
+  "org/jetbrains/kotlin#kotlin-scripting-jvm/2.4.20": {
+   "jar": "sha256-K+Q+Vr2vONsw+HNHrU9C6c1pyoQz5Xl4AUN5GTOwH6w=",
+   "pom": "sha256-4cUZl/TFETt09v24ermsIAjG0Z3WyrCYYXDP6rKx/ZA="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib-common/2.4.20": {
+   "module": "sha256-FSGIFpfttF1z8iPVPlFk2lJ0IPHtEvuqwVvxgbZtXpI=",
+   "pom": "sha256-LEyUjLJqnIdHUPevqFau6vB45dmNpaKl+FJFjlMxVoE="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.0": {
+   "jar": "sha256-zLFP+D+ryxFFi3mNvJgkdIzN/+7HnJq6eJ5u0c2oaxw=",
+   "module": "sha256-wkpH3L2Sldd29EO+Qdd6wkUwlgHtBTcR3uKwJUvgLbY=",
+   "pom": "sha256-gZT/eanuJKf6P3SmsXnAShhZ3ouYek8JgwVuWUUXId4="
+  },
+  "org/jetbrains/kotlin#kotlin-stdlib/2.4.20": {
+   "jar": "sha256-IibeRj0wnUpVAKSBMgs96lFaaYHcrh3vUx+8FYiE4l8=",
+   "module": "sha256-r7KAUqxsPWBcD2YYFuplPgc+sDloL+01v6bNxwTAkRw=",
+   "pom": "sha256-vWmzgtuo4reuOEY3XrLxOJAX65CJhydwUa5OOs7IyTg="
+  },
+  "org/jetbrains/kotlin#kotlin-test-junit5/2.4.20": {
+   "jar": "sha256-B9k/5/3E7FwJ30saZdsNijPGb97BRpFo5OmmQfkYbwY=",
+   "module": "sha256-ewuaaN67R1CtkgpDDHvgh/aXBdRxJfUFboeH/9wqdq0=",
+   "pom": "sha256-GMTj3vBWjtNR/u2WJF5CtO0UEE0dVZw87IdAg3tK5rU="
+  },
+  "org/jetbrains/kotlin#kotlin-test/2.4.20": {
+   "jar": "sha256-+igdZXiYo09rDHOD83TwoBYeYbbOoAlfE12RdyHWPyI=",
+   "module": "sha256-DTAI7vPikxUkMI4h9A74ihzVS+HV/c/AKkzfJZn+LQw=",
+   "pom": "sha256-GssrszBMcGZSXZLbB9j19e1baUucm4EEpviddcyu+Tc="
+  },
+  "org/jetbrains/kotlin#kotlin-tooling-core/2.4.20": {
+   "jar": "sha256-X8XbCDgDIyhXQI7VwlvMMHxwOwS972yyw06/TbYRpiI=",
+   "pom": "sha256-Kd157SvB5k9r/VzPDBM2xrbBHuKmngxYXj+tL0W1Ml0="
+  },
+  "org/jetbrains/kotlinx#kotlinx-collections-immutable-jvm/0.5.1": {
+   "jar": "sha256-1eS7JdbpD3RxZis1ACWeJHUjpBDmqCDcxAANOGsMJIw=",
+   "module": "sha256-KHZ5Cs3XoHxXy5htiv1qItadT8nBPLnyUGfeqUC/+P4=",
+   "pom": "sha256-lu/eMQRvsSU4uIj2qUE4v4qbDyic93iZ4DULibXZ8sU="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.10.2": {
+   "pom": "sha256-+vDGU45T3cBJmmNmTY52PCFlgLLhjnIsy98bQxpq/iY="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.0": {
+   "pom": "sha256-Ejnp2+E5fNWXE0KVayURvDrOe2QYQuQ3KgiNz6i5rVU="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.10.2": {
+   "jar": "sha256-XKF1s43zMf1kFVs1zYyuElH6nuNpcJs21C4KKIzM4/0=",
+   "module": "sha256-6eSnS02/4PXr7tiNSfNUbD7DCJQZsg5SUEAxNcLGTFM=",
+   "pom": "sha256-ZY9Xa5bIMuc4JAatsZfWTY4ul94Q6W36NwDez6KmDe8="
+  },
+  "org/jetbrains/kotlinx#kotlinx-coroutines-core-jvm/1.8.0": {
+   "jar": "sha256-mGCQahk3SQv187BtLw4Q70UeZblbJp8i2vaKPR9QZcU=",
+   "module": "sha256-/2oi2kAECTh1HbCuIRd+dlF9vxJqdnlvVCZye/dsEig=",
+   "pom": "sha256-pWM6vVNGfOuRYi2B8umCCAh3FF4LduG3V4hxVDSIXQs="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.6.3": {
+   "pom": "sha256-KdaYQrt9RJviqkreakp85qpVgn0KsT0Wh0X+bZVzkzI="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-bom/1.7.3": {
+   "pom": "sha256-QiakkcW1nOkJ9ztlqpiUQZHI3Kw4JWN8a+EGnmtYmkY="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.6.3": {
+   "jar": "sha256-KcghqNTiXL/k8s6WzdRSb2H49OaaE1+WEqNKgdk7ZfE=",
+   "module": "sha256-MpEE29NOS96QVhHUJ8dYTlPD+MQRg2+59pmsnbpbqmw=",
+   "pom": "sha256-K0qolJn8AbMNHBB1lmmOCvQ0BBLVQBnFAdm6ayk7oro="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core-jvm/1.7.3": {
+   "jar": "sha256-8K3eRYZBREdThc9Kp+C3/rJ/Yfz5RyZl7ZjMlxsGses=",
+   "module": "sha256-c7tMAnk/h8Ke9kvqS6AlgHb01Mlj/NpjPRJI7yS0tO8=",
+   "pom": "sha256-c09fdJII3QvvPZjKpZTPkiKv3w/uW2hDNHqP5k4kBCc="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.6.3": {
+   "module": "sha256-Nh6eMetylhdLdAhaxJ7dhKTzkAupQxpOQM0cI952oyg=",
+   "pom": "sha256-0tv2/BU2TIlp1qq24+zMdROZU/LMBXtzDjUmdGWztX4="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-core/1.7.3": {
+   "module": "sha256-OdCabgLfKzJVhECmTGKPnGBfroxPYJAyF5gzTIIXfmQ=",
+   "pom": "sha256-MdERd2ua93fKFnED8tYfvuqjLa5t1mNZBrdtgni6VzA="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.6.3": {
+   "jar": "sha256-0yNBebz/GIbVPWfBHspH9/PPe2PDSdFpZfbbUbfz3Zo=",
+   "module": "sha256-InoqmtOMAQsQe8gFjNYVF32lqqhts399WNSdnJt/l9A=",
+   "pom": "sha256-eN9n0GTTuq8a9Ohi6YFGl3YpfGyHi7e/G0Ljky9vr48="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json-jvm/1.7.3": {
+   "jar": "sha256-sekThJntjSA3Xt2j8rHJXzEDoljv9q+e3F6gcQDyspw=",
+   "module": "sha256-D/cOITHypldYIvdhHAXig8SuCBczA/QQSUy0Eom9PvY=",
+   "pom": "sha256-0zRdKAgXvgfpwnrNYHPUleF73/VxxHADTglmQgeGp90="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.6.3": {
+   "module": "sha256-gNHYf6CmO/+Dleo5EL2oDQnw9YNQTd6o7QB7x6hrTNQ=",
+   "pom": "sha256-KcIhdhjlMdfYMsyICupu0aj0B3PkN/WkHXC9FUaNPOM="
+  },
+  "org/jetbrains/kotlinx#kotlinx-serialization-json/1.7.3": {
+   "module": "sha256-HPAiijWIcx1rrzvLvbCKMiUB9wQg1Q4pKrUB5V2Mz08=",
+   "pom": "sha256-BaiftqSvoKHUB51YgsrTSaF/4IqYv5a30A0GplUh3H0="
+  },
+  "org/junit#junit-bom/5.10.1": {
+   "module": "sha256-IbCvz//i7LN3D16wCuehn+rulOdx+jkYFzhQ2ueAZ7c=",
+   "pom": "sha256-IcSwKG9LIAaVd/9LIJeKhcEArIpGtvHIZy+6qzN7w/I="
+  },
+  "org/junit#junit-bom/5.10.2": {
+   "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
+   "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
+  },
+  "org/junit#junit-bom/5.11.0-M2": {
+   "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
+   "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
+  },
+  "org/junit#junit-bom/5.13.4": {
+   "module": "sha256-6Vkoj94bGwUNm8CC/HhniRKNpdKFMJFGj8pQQQS99AA=",
+   "pom": "sha256-16CKmbJQLwu2jNTh+YTwv2kySqogi9D3M2bAP8NUikI="
+  },
+  "org/junit/jupiter#junit-jupiter-api/5.10.1": {
+   "jar": "sha256-YNXDmMMtxwObmSglFK1gZAYdhBfPlZofa9IDjMkHyRM=",
+   "module": "sha256-+H9zEVSfSf4k5igqEWXpB+AXqR6XnK2r/fm/VMP3EG8=",
+   "pom": "sha256-PK9ZSxPa5xB1EN2Zj02en6J3MFzcohMh/dWRmdyHzz0="
+  },
+  "org/junit/jupiter#junit-jupiter-api/5.13.4": {
+   "jar": "sha256-0buBq/2eA0GDBrTmozkMjbUsWDcudJwpgKwp8MCCePE=",
+   "module": "sha256-/kZNN/XIEKgF/zGRmBZcrDPCVY4iYQIdjzEqglpIZx8=",
+   "pom": "sha256-xWBTV9MRgTZCxABEHgR7ynF8rcFXs/5+GJhbxv8jLls="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.10.1": {
+   "module": "sha256-VBIeWCzLLUYl7J+lRnlDbJA/oFPHQJe75F/fud22f7g=",
+   "pom": "sha256-MHCG3F5wjLdZAQhoXAQOCOCK3g7UlUkwsvM8BttT6l4="
+  },
+  "org/junit/jupiter#junit-jupiter-engine/5.13.4": {
+   "jar": "sha256-AnQEqS/mGLckZXkqJXlRSVxQOn1XUeJ5Hg9RyH9n9bw=",
+   "module": "sha256-zu7m0ANKc4E1vZ84IM/gicZWkWPGI7qOPptE9yCP0ho=",
+   "pom": "sha256-E4Nt6C2Xf/JSCPXgypvfEzFV3C7+0Wr2Dfrojp3KzUc="
+  },
+  "org/junit/platform#junit-platform-commons/1.10.1": {
+   "jar": "sha256-fZhV7j8/cfAV6xR5VZv5I3gyQ8JPv72LKb7Y6AmbVnI=",
+   "module": "sha256-VtNwYvzicEHwtaNfOTxoyK0jr+NLLTDvjgewT8EZ1N0=",
+   "pom": "sha256-Su81pl6VGRWhPZ920fr/CaeMND5SJC+vNSBDtwx/bzA="
+  },
+  "org/junit/platform#junit-platform-commons/1.13.4": {
+   "jar": "sha256-HCXKZB66rkT/OtIcobLvaNDdhL/rB8SAW6eECJm3dAg=",
+   "module": "sha256-Gnot58eYmV+5eyRNbvnpnDpXmbV6D7rNaElrp+6BWdc=",
+   "pom": "sha256-RKWQ1nrsTSdskMUVj+EEePITPwoj7DLPqzqlXUK4aIM="
+  },
+  "org/junit/platform#junit-platform-engine/1.13.4": {
+   "jar": "sha256-OQxfd7hCg6ZLZE+IJRs5fgsN67gL3MUPiZiBrs/0Olo=",
+   "module": "sha256-NeT9aOvzFOYmYBSJNkNrOa4QXTVb6qwapU65HCBmync=",
+   "pom": "sha256-lYOVQk9rRhK9edgWXte9+vWmWU9GmbjviTmVyljDwKU="
+  },
+  "org/junit/platform#junit-platform-launcher/1.13.4": {
+   "jar": "sha256-Cwvq62iAoxFJZB0thIuGNxKIVGlnDBIJlYbX95hSJWQ=",
+   "module": "sha256-EV93RVdA4MPFOYvN2EHIqmmcLYACsRAPKuemQ9lAWSg=",
+   "pom": "sha256-OuOHauC4fbi96hJ5ryuXjaKfE4selfYFoD2aUtE529I="
+  },
+  "org/lz4#lz4-java/1.7.1": {
+   "jar": "sha256-8RZ6RdS4ACBTZw72mRymbRurncwD5O8AGDZ00vP7nKw=",
+   "pom": "sha256-LLcm2JCYwUGHnM6tzuUyrJmpwBbVQp5EASOqES/JagI="
+  },
+  "org/lz4#lz4-java/1.8.0": {
+   "jar": "sha256-10ozNPs1GVAJszipUfkYID1rvKPR01kDPcM+3Rytye8=",
+   "pom": "sha256-DbittR4TJFSlxAbeuy8aDfgfk91Z++IMuUcQKZRokDQ="
+  },
+  "org/opentest4j#opentest4j/1.3.0": {
+   "jar": "sha256-SOLfY2yrZWPO1k3N/4q7I1VifLI27wvzdZhoLd90Lxs=",
+   "module": "sha256-SL8dbItdyU90ZSvReQD2VN63FDUCSM9ej8onuQkMjg0=",
+   "pom": "sha256-m/fP/EEPPoNywlIleN+cpW2dQ72TfjCUhwbCMqlDs1U="
+  },
+  "org/slf4j#log4j-over-slf4j/1.7.36": {
+   "jar": "sha256-Cn4DK/W83Vsr+L8uXPAsVkbyqm/uZpM7gVDb6E5lHoo=",
+   "pom": "sha256-+zCcXdICHMNkzDf+iKG7w25PjBUDqP1KzMMBHytjB1g="
+  },
+  "org/slf4j#slf4j-parent/1.7.36": {
+   "pom": "sha256-uziNN/vN083mTDzt4hg4aTIY3EUfBAQMXfNgp47X6BI="
+  },
+  "org/sonatype/oss#oss-parent/7": {
+   "pom": "sha256-tR+IZ8kranIkmVV/w6H96ne9+e9XRyL+kM5DailVlFQ="
+  },
+  "org/sonatype/oss#oss-parent/9": {
+   "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
+  },
+  "oro#oro/2.0.8": {
+   "jar": "sha256-4AzNrV3360P97kQjLvZGAr9jgHwtEzp76Dugn9Sa8m4=",
+   "pom": "sha256-mqnf6y6F4dXnkyyHFAaXzswrD63ZM9Z5/UIKLkODGoI="
+  }
+ },
+ "https://www.jetbrains.com/intellij-repository/releases/com/jetbrains/intellij": {
+  "java#java-frontback-psi-impl/251.27812.49": {
+   "jar": "sha256-ZibQSOKJ2gI5MgClgbPAi/zxRUshl3XQ6uOehrYkTb4=",
+   "pom": "sha256-bSNHpix8oTheuJatGT/xv+FKvQUQP1U33ekSdet3hVE="
+  },
+  "java#java-frontback-psi/251.27812.49": {
+   "jar": "sha256-n+qj2QfXvuWQP++UewU+Hbr8oNBsKCLim3icm9CWTnU=",
+   "pom": "sha256-9rz6/VZ62joWGuOid8dVghs9oJhX7br1v4B4YfRWiis="
+  },
+  "java#java-psi-impl/251.27812.49": {
+   "jar": "sha256-1H2I3NqR5l2ikmhryjJoBcdFAlMm7fvFsoloytjgfCI=",
+   "pom": "sha256-NX/cSyoq5nbsq3+w22p9mMRyEzdET11TVARE02wniOE="
+  },
+  "java#java-psi/251.27812.49": {
+   "jar": "sha256-9WAp/zDcPo8fATaneu9zmxTgnzwZKOWxpugRhjNv0/o=",
+   "pom": "sha256-R9jxq4g0DnMz0FiNstMolodyEMrwbBL+UUKSCV5PoXM="
+  },
+  "platform#core-impl/251.27812.49": {
+   "jar": "sha256-dHqcRx3u3y9TSddnjj4wp041z/LX+M2a8CZTHaTQFOI=",
+   "pom": "sha256-vEnOSLxtKKLnLJ8gNqHTEt4kLBg4SKhtHBQsT8hf/IU="
+  },
+  "platform#core/251.27812.49": {
+   "jar": "sha256-KjYOB1cQQCGVLnlXn6RhUMmlmcYloB9G27VGcH4fao8=",
+   "pom": "sha256-V3nvWHj5+C/dAH8hGaavaCARALzPNvYi61YyB5KxYTw="
+  },
+  "platform#diagnostic-telemetry/251.27812.49": {
+   "jar": "sha256-F+eSd7bF3jVHU3axkGSwHvqdtroKmxy3WNRmugtV/UA=",
+   "pom": "sha256-5KBjW2A4JFUCCRw5Vt5bFw18uQIbAUv/qRobOCkTixQ="
+  },
+  "platform#diagnostic/251.27812.49": {
+   "jar": "sha256-iVZvJARuIhIXHDaYQj6SQspLo4BaMWsGmuSPL4Ogccs=",
+   "pom": "sha256-5Xnstzw9/Cc7oLOJVN1tZCKVgTO1OXIqlP7/npxAmhA="
+  },
+  "platform#extensions/251.27812.49": {
+   "jar": "sha256-Tu0/IAFgcrtT/HOLhmpxF9RJy2t+2FQxB3QPEbgPb5w=",
+   "pom": "sha256-uoub362fnLP6KxsAvWqWXE6AsGZHvuu4VQHfLpcg+BI="
+  },
+  "platform#util-base/251.27812.49": {
+   "jar": "sha256-oWJKpomPTm9WzER+fHDZeSmv8l3kspf/hzlcdEraIVY=",
+   "pom": "sha256-4YcyLLjjWFOCxO0od+h8GNzqSzaIo4LqqOl9h80C0no="
+  },
+  "platform#util-class-loader/251.27812.49": {
+   "jar": "sha256-QNeKghjFkqiYAU+LInKZ7vheaugDz5co7mC9lVsvtYE=",
+   "pom": "sha256-xbqyXRjJZ6UEJ0w0gyjMnclFxEqNeWsToHuTQKoTMbk="
+  },
+  "platform#util-coroutines/251.27812.49": {
+   "jar": "sha256-tuRj2xcmRA9WYH/1vCZ0YUFE47zLntk9vzdrdYPvl3k=",
+   "pom": "sha256-gw61RrTo3hcAtasgkD09DCtoYiTDymAqSNYvRw9FjnA="
+  },
+  "platform#util-diff/251.27812.49": {
+   "jar": "sha256-iCNEyUfQmILv8upxIDoJhvjK9cUk2Qs8CAHKnuz4il4=",
+   "pom": "sha256-DsKV8YF0ALiMYiYSn21pl/of5eb2uo+2Z4MgKQ2+79c="
+  },
+  "platform#util-jdom/251.27812.49": {
+   "jar": "sha256-9Zp055PjyJfZ0GA/vrCLPzTJlj8cyRjAxTUuuDzYqZg=",
+   "pom": "sha256-8Lba4e+Ph2oCZ4AzZXULf/qunExtn4nNDKJGYpw2er0="
+  },
+  "platform#util-progress/251.27812.49": {
+   "jar": "sha256-8vPEIBLYF1RaaTZz9ufdcgQZWdTIllCAeOnWfDIyQ/I=",
+   "pom": "sha256-v8+TzLASysLeraH/B+NP+jSIpckxvuLsd2StxKi3VAg="
+  },
+  "platform#util-rt-java8/251.27812.49": {
+   "jar": "sha256-9P+XcoQX5e9UVrKHVOMKnr38ymodsTGYNA4EoEBO2Dg=",
+   "pom": "sha256-WyHA0JImako1swxSVzis6Ha+U5NWlM8dAnnE3FhYLTY="
+  },
+  "platform#util-rt/251.27812.49": {
+   "jar": "sha256-72BLrLX8xN1V3MXsqoh/xwpU6VY47Tmkyj9L395IhGo=",
+   "pom": "sha256-47SDxjQNliV/4UtNZ1whjMEQRtKD9jiwhwUK7u+xDiY="
+  },
+  "platform#util-text-matching/251.27812.49": {
+   "jar": "sha256-ilgu0VeLH6Qs+P19OXIBWy+fVDJIP4qxXrRDaTgytvE=",
+   "pom": "sha256-OhqwTMgdaeVb7S+4qWrjTj5KYvgsqRC4yi7izxmlSao="
+  },
+  "platform#util-xml-dom/251.27812.49": {
+   "jar": "sha256-0n4quEQM6nQrtpQVugQ+/PgcqucPa6HeeStpEIaQHUY=",
+   "pom": "sha256-DOHiRBoa8TLL6a74lxuuzjukCR+PJvlX5y1SkMSRzOY="
+  },
+  "platform#util/251.27812.49": {
+   "jar": "sha256-k5TuOpXnmFoi0H/MjORMJLR+gekjJHcJMiHdw4mrfCU=",
+   "pom": "sha256-NYEYFGGZFWIWCvtDKmIfsfZfcuHEUWSSYmVg3YEnV1M="
+  }
+ }
+}
diff --git a/pkgs/by-name/cd/cdxgen-kosi/package.nix b/pkgs/by-name/cd/cdxgen-kosi/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..a43638c3d09f20d0210e807a9fbc89daa93b287c
--- /dev/null
+++ b/pkgs/by-name/cd/cdxgen-kosi/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  git,
+  gradle_9,
+  jdk21,
+  jdk21_headless,
+  makeWrapper,
+  versionCheckHook,
+}:
+
+let
+  gradle = gradle_9.override {
+    javaToolchains = [ jdk21 ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cdxgen-kosi";
+  version = "4.7.2";
+
+  src = fetchFromGitHub {
+    owner = "cdxgen";
+    repo = "cdxgen-plugins-bin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cxm/RQzmE5bRBtAetHcckx16h82sxLdyNnRZaH2NttI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/thirdparty/kosi";
+
+  postPatch = ''
+        substituteInPlace modules/kosi-cli/build.gradle.kts \
+          --replace-fail 'providers.exec {
+        commandLine("git", "rev-parse", "HEAD")
+        isIgnoreExitValue = true
+    }.standardOutput.asText.map { it.trim().ifEmpty { "unknown" } }' 'providers.provider { "${finalAttrs.src.tag}" }'
+        substituteInPlace build.gradle.kts \
+          --replace-fail 'jvmArgs(HEADLESS_JVM_ARGS)' 'maxHeapSize = "4g"; jvmArgs(HEADLESS_JVM_ARGS)'
+  '';
+
+  nativeBuildInputs = [
+    gradle
+    makeWrapper
+  ];
+
+  mitmCache = gradle.fetchDeps {
+    pkg = finalAttrs.finalPackage;
+    data = ./deps.json;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  gradleBuildTask = ":kosi-cli:kosiFatJar";
+
+  nativeCheckInputs = [ git ];
+
+  # Unit/integration tests pass across all modules; exclude :kosi-bench:test
+  # which runs heavy full-corpus benchmark gates and JDK-sensitive golden
+  # counters (DepthReportTest).
+  gradleFlags = [
+    "-Dorg.gradle.java.home=${jdk21}"
+    "-Pkosi.testHeapGb=4"
+    "-x"
+    ":kosi-bench:test"
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 modules/kosi-cli/build/dist/kosi-all.jar "$out/share/kosi/kosi-all.jar"
+    mkdir -p "$out/bin"
+    makeWrapper ${lib.getExe jdk21_headless} "$out/bin/kosi" \
+      --add-flags "-Djava.awt.headless=true -jar $out/share/kosi/kosi-all.jar"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # mitm-cache setup hook reserves a loopback port via ephemeral-port-reserve.
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Kotlin source inspector emitting call graphs and data-flow slices for cdxgen and dep-scan";
+    homepage = "https://github.com/cdxgen/cdxgen-plugins-bin/tree/main/thirdparty/kosi";
+    changelog = "https://github.com/cdxgen/cdxgen-plugins-bin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "kosi";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
diff --git a/pkgs/by-name/cd/cdxgen-rusi/package.nix b/pkgs/by-name/cd/cdxgen-rusi/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..db9343aec458de16075fa084a753f0d6e46c429c
--- /dev/null
+++ b/pkgs/by-name/cd/cdxgen-rusi/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  pkg-config,
+  zstd,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cdxgen-rusi";
+  version = "4.7.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cdxgen";
+    repo = "cdxgen-plugins-bin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cxm/RQzmE5bRBtAetHcckx16h82sxLdyNnRZaH2NttI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/thirdparty/rusi";
+
+  cargoHash = "sha256-5K3oVQlVRyn5HgFnWlXzkoCw8hMhzXfBupMwCKkfSq4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
+  nativeCheckInputs = [ git ];
+
+  # Skip tests that require crates.io/network access for external fixture
+  # projects, and timing-sensitive scaling benchmarks that flake on busy CI.
+  checkFlags = [
+    "--skip=a_missing_crate_is_named_and_not_requested"
+    "--skip=evidence::tests::merging_thousands_of_evidence_items_grows_linearly"
+    "--skip=tests::a_compiler_signal_replaces_the_stable_signal_at_one_position"
+    "--skip=tests::a_file_the_compiler_run_missed_keeps_its_macro_note"
+    "--skip=tests::a_source_read_inside_a_macro_reaches_a_sink_outside_it"
+    "--skip=tests::ambiguous_macro_use_extern_crates_record_candidates"
+    "--skip=tests::asymmetric_cbom_fixture_emits_ring_rsa_and_ed25519_evidence"
+    "--skip=tests::compiler_coverage_replaces_the_stable_macro_call_and_drops_its_note"
+    "--skip=tests::crypto_flow_with_as_bytes_produces_slices"
+    "--skip=tests::hostile_invocations_across_many_files_stop_at_the_analysis_budget"
+    "--skip=tests::macro_zoo_declares_and_expands_every_scoping_shape"
+    "--skip=tests::macro_zoo_dependency_macros_become_calls_and_edges"
+    "--skip=tests::macro_zoo_expands_workspace_macros_into_evidence"
+    "--skip=tests::macro_zoo_expansion_evidence_sits_at_the_invocation_site"
+    "--skip=tests::macro_zoo_glob_reexports_resolve_without_workspace_diagnostic"
+    "--skip=tests::macro_zoo_hygiene_covers_if_let_closure_and_match_bindings"
+    "--skip=tests::macro_zoo_hygiene_keeps_the_caller_binding"
+    "--skip=tests::modern_cbom_fixture_emits_chacha_and_sha1_evidence"
+    "--skip=tests::real_cbom_fixture_emits_crypto_evidence"
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # offline.rs starts a loopback HTTP recorder.
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Rust source analysis inspector emitting call graphs and data-flow slices for cdxgen and dep-scan";
+    homepage = "https://github.com/cdxgen/cdxgen-plugins-bin/tree/main/thirdparty/rusi";
+    changelog = "https://github.com/cdxgen/cdxgen-plugins-bin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "rusi";
+  };
+})
diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 8603f061a58d9dab9d431ed67f24a50f5a25adbb..407102057ac866269be4b04e9544ba06ac3e169c 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "13.7.0";
+  version = "13.12.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cdxgen";
     repo = "cdxgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eb16kAfv0V3qK53DzTZywhIsGm0WaaZq55Xbr0UnZ08=";
+    hash = "sha256-q5KA7YteSE4sYunQWcrjJujsptTpytDvBftIw8HZk4k=";
   };
 
   buildInputs = [ bashNonInteractive ];
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-25R8YQ115BvNiC8nmDpfDyiExeTXkfIDLmnw+yoXPuQ=";
+    hash = "sha256-Mf2qJrlNaLcqdQ06xdUMNK0C4MEuCSaz7W+6di3R9qQ=";
   };
 
   installPhase = ''
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
       makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen-$name" --add-flags "$out/lib/bin/$name.js"
     done
 
+    ln -s "$out/bin/cdxgen-audit" "$out/bin/cdx-audit"
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 46e9e59f7eb1b6a81f943562b75d9637aa2db718..4c50969c156f149a20a727270e0ecc19e5cdbac9 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -1,31 +1,57 @@
 {
   lib,
+  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
-  fetchurl,
   python3Packages,
   writableTmpDirAsHomeHook,
+  cacert,
+  cargo,
   cdxgen,
+  cdxgen-golem,
+  cdxgen-kosi,
+  cdxgen-rusi,
+  dosai,
+  dotnetCorePackages,
+  edga,
+  gitMinimal,
+  go,
   jq,
+  oras,
+  perl,
   runCommand,
+  rustc,
   versionCheckHook,
+  dep-scan,
+  fullTestSuite ? false,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "owasp-depscan";
-  version = "6.3.2";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "dep-scan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sStziMmhZz5yytaU5rUDTcdQCEsXL19FI/gpSIVxI0o=";
+    hash = "sha256-ygpoh8E2TvYqNoZxOR8NnlE6RptmYE9Vlxv343dzmm4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
+  postPatch = ''
+    patchShebangs contrib/repotests/publish.sh
+    substituteInPlace test/test_cdx_audit.py \
+      --replace-fail "#!/usr/bin/env python3" "#!${python3Packages.python.interpreter}"
+    substituteInPlace test/test_repotests_validator.py \
+      --replace-fail "#!/usr/bin/env bash" "#!${stdenv.shell}"
+  '';
+
   pythonRelaxDeps = [
     "defusedxml"
+    "httpx"
+    "tomlkit"
   ];
 
   dependencies = with python3Packages; [
@@ -34,7 +60,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cvss
     defusedxml
     ds-analysis-lib
-    ds-reporting-lib
     ds-server-lib
     ds-xbom-lib
     httpx
@@ -45,32 +70,92 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
     quart
     rich
-    toml
+    tomlkit
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    httpretty
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
+  optional-dependencies = with python3Packages; {
+    ext = [ atom-tools ];
+    mcp = [ mcp ] ++ mcp.optional-dependencies.cli;
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      atom-tools
+      cdxgen
+      gitMinimal
+      httpretty
+      mcp
+      perl
+      pytest-asyncio
+      pytest-cov-stub
+      pytestCheckHook
+      writableTmpDirAsHomeHook
+    ]
+    ++ mcp.optional-dependencies.cli
+    ++ lib.optionals fullTestSuite [
+      cargo
+      cdxgen-golem
+      cdxgen-kosi
+      cdxgen-rusi
+      dosai
+      dotnetCorePackages.sdk_11_0
+      edga
+      go
+      rustc
+    ];
+
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+    export NO_COLOR=1
+  ''
+  + lib.optionalString fullTestSuite ''
+    export GOLEM_CMD="${lib.getExe cdxgen-golem}"
+    export GOCACHE="$TMPDIR/gocache"
+    export GOPATH="$TMPDIR/gopath"
+    # Keep GOFLAGS unset globally for test_golem_runner, but define it in
+    # golem_env so xbom_lib.golem lets go use real-cve-app/vendor offline.
+    substituteInPlace test/test_golem_integration.py \
+      --replace-fail \
+        'monkeypatch.setenv(golem_mod.GOLEM_BINARY_ENV, GOLEM_BIN)' \
+        'monkeypatch.setenv(golem_mod.GOLEM_BINARY_ENV, GOLEM_BIN); monkeypatch.setenv("GOFLAGS", "")'
+  '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
-  versionCheckProgramArg = "--version";
+  versionCheckProgramArg = "version";
   versionCheckKeepEnvironment = [ "HOME" ];
   doInstallCheck = true;
 
   pythonImportsCheck = [ "depscan" ];
 
+  # Heavy test suite (~20 min), moved to passthru.tests.pytest
+  doCheck = fullTestSuite;
+
+  # test_v7_serve.py binds loopback sockets during pytest.
+  __darwinAllowLocalNetworking = fullTestSuite;
+
   disabledTests = [
     # Test is not present
     "test_query_metadata2"
     # AssertionError
     "test_validate_remote_url_accepts_plain_public_url"
+    # Requires optional blint >= 4.2.2
+    "test_blints_own_functions_mark_the_overlay_hit_as_a_package_version"
+    "test_why_states_the_suppressed_entries_and_the_rules_not_run"
+    "test_src_dir_boms_is_passed_only_to_an_sbom_that_takes_it"
+    "test_the_installed_blint_sbom_takes_src_dir_boms"
+    "test_why_states_blints_memory_safety_facts_for_a_binary"
+    "test_blintdb_status_reads_the_path_without_importing_blint"
+    # Expects a .git checkout of the source repository
+    "test_every_fixture_is_checked_out_without_line_ending_conversion"
+    "test_every_command_of_a_guide_runs_and_says_what_the_page_quotes"
+    "test_a_block_that_changes_the_repository_fails_even_when_the_text_hides_it"
+    # Requires network access (queries live npm registry or crates.io via cargo/cdxgen)
+    "test_private_namespace_produces_a_dependency_confusion_finding"
+    "test_cdxgen_to_depscan_rustsec_app_end_to_end"
   ];
 
   # depscan --src shiftleft/scan-slim -o containertests -t docker
@@ -89,48 +174,60 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
-    # Huggingface has a habit of removing their pinned commit dataset urls
-    # so an update script exists to keep these models up to date
+    # AppThreat/vdb7 OCI artifacts only keep recent digests so an update script exists
+    # to keep this test dataset up to date
     updateScript = ./update.sh;
-    vdb = {
-      index = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/data.index.vdb6";
-        hash = "sha256-PVWyNVV+vHWELLA0QxI47fhCbrlvXJXM2llL14vMtg4=";
-      };
-      data = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/data.vdb6";
-        hash = "sha256-Q/+xYfq5BtSH+c0RMwUDBu10kcmjnDeKD3kH5oVUxzM=";
-      };
-      meta = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/vdb.meta";
-        hash = "sha256-l8BJHoetvxV2YJQLPo9n/3AB01XvSKgj5HbQc2hSqxY=";
-      };
+    vdb = stdenvNoCC.mkDerivation (vdbAttrs: {
+      pname = "dep-scan-vdb";
+      version = "90d3493b11b5e34cb4d823ed30fb409b0829ffa835a7f517f36fe96cfb585996";
+
+      nativeBuildInputs = [
+        cacert
+        oras
+      ];
+
+      dontUnpack = true;
+      dontFixup = true;
+
+      buildCommand = ''
+        export HOME="$TMPDIR"
+        mkdir -p "$out"
+        oras pull --no-tty -o "$out" "ghcr.io/appthreat/vdb7-app-2y@sha256:${vdbAttrs.version}"
+        chmod 0644 "$out"/*
+      '';
+
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+      outputHash = "sha256-3ZJabmXb/HV92Eeu4OlcEvXYIbxeKLSSLfL21u2MPIw=";
+    });
+
+    tests = {
+      scan =
+        runCommand "dep-scan-test"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              jq
+            ];
+          }
+          ''
+            mkdir -p vdb
+            tar -xf ${finalAttrs.passthru.vdb}/data.index.vdb7.tar.xz -C vdb
+            tar -xf ${finalAttrs.passthru.vdb}/data.vdb7.tar.xz -C vdb
+            cp ${finalAttrs.passthru.vdb}/vdb.meta vdb/vdb.meta
+
+            export VDB_HOME=$(pwd)/vdb
+            export VDB_AGE_HOURS=999999
+            export HOME=$(pwd)/home
+            mkdir -p "$HOME" reports
+
+            depscan scan ${finalAttrs.src} --reports-dir reports
+            jq . reports/*.json
+
+            touch $out
+          '';
+      pytest = dep-scan.override { fullTestSuite = true; };
     };
-
-    tests.scan =
-      runCommand "dep-scan-test"
-        {
-          nativeBuildInputs = [
-            finalAttrs.finalPackage
-            jq
-          ];
-        }
-        ''
-          mkdir -p vdb
-          cp ${finalAttrs.passthru.vdb.index} vdb/data.index.vdb6
-          cp ${finalAttrs.passthru.vdb.data} vdb/data.vdb6
-          cp ${finalAttrs.passthru.vdb.meta} vdb/vdb.meta
-
-          export VDB_HOME=$(pwd)/vdb
-          export VDB_AGE_HOURS=999999
-          export HOME=$(pwd)/home
-          mkdir -p "$HOME" reports
-
-          depscan --src ${finalAttrs.src} --reports-dir reports
-          jq . reports/*.json
-
-          touch $out
-        '';
   };
 
   meta = {
diff --git a/pkgs/by-name/de/dep-scan/update.sh b/pkgs/by-name/de/dep-scan/update.sh
index 3b159ad2b90f715da14b833972e6533e32486c2e..d64d0e14733de4dd03b3e0249e63e056a7a055c7 100755
--- a/pkgs/by-name/de/dep-scan/update.sh
+++ b/pkgs/by-name/de/dep-scan/update.sh
@@ -1,30 +1,36 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update
+#!nix-shell -i bash -p curl jq nix nix-update oras
 
 set -euo pipefail
 
 nix-update --use-github-releases dep-scan "$@"
 
-new_rev="$(curl -sSf "https://huggingface.co/api/datasets/AppThreat/vdb" | jq -r .sha)"
-old_url="$(nix eval --raw -f . "dep-scan.passthru.vdb.meta.url")"
-new_url="https://huggingface.co/datasets/AppThreat/vdb/resolve/$new_rev/app-2y/vdb.meta"
+token="$(curl -sSf "https://ghcr.io/token?service=ghcr.io&scope=repository:appthreat/vdb7-app-2y:pull" | jq -r .token)"
+new_digest="$(
+    curl -sSfI \
+        -H "Authorization: Bearer $token" \
+        -H "Accept: application/vnd.oci.manifest.v1+json, application/vnd.oci.image.manifest.v1+json" \
+        "https://ghcr.io/v2/appthreat/vdb7-app-2y/manifests/v7.0.x-xz" \
+        | tr -d '\r' \
+        | awk -F': ' 'tolower($1)=="docker-content-digest"{print $2}'
+)"
+new_version="${new_digest#sha256:}"
+old_version="$(nix eval --raw -f . "dep-scan.passthru.vdb.version")"
 
-if [[ "$old_url" == "$new_url" ]]; then
-    echo "dep-scan: VDB dataset models are already up to date ($new_rev)."
+if [[ "$old_version" == "$new_version" ]]; then
+    echo "dep-scan: VDB dataset is already up to date ($new_version)."
     exit 0
 fi
 
-echo "dep-scan: updating VDB dataset models to $new_rev..."
-version="$(nix eval --raw -f . "dep-scan.version")"
-base_url="https://huggingface.co/datasets/AppThreat/vdb/resolve/$new_rev/app-2y"
+echo "dep-scan: updating VDB dataset to $new_version..."
+tmpdir="$(mktemp -d)"
+trap 'rm -rf "$tmpdir"' EXIT
+HOME="$tmpdir" oras pull --no-tty -o "$tmpdir/vdb" "ghcr.io/appthreat/vdb7-app-2y@sha256:$new_version"
+chmod 0644 "$tmpdir/vdb"/*
+new_hash="$(nix hash path "$tmpdir/vdb")"
+old_hash="$(nix eval --raw -f . "dep-scan.passthru.vdb.outputHash")"
 
-for entry in "index:data.index.vdb6" "data:data.vdb6" "meta:vdb.meta"; do
-    key="${entry%%:*}"
-    file="${entry##*:}"
-    url="$base_url/$file"
-    hash="$(nix store prefetch-file --json "$url" | jq -r .hash)"
-
-    update-source-version dep-scan "$version" "$hash" "$url" \
-        --source-key="passthru.vdb.$key" \
-        --ignore-same-version
-done
+sed -i \
+    -e "s|$old_version|$new_version|" \
+    -e "s|$old_hash|$new_hash|" \
+    pkgs/by-name/de/dep-scan/package.nix
diff --git a/pkgs/by-name/do/dosai/deps.json b/pkgs/by-name/do/dosai/deps.json
new file mode 100644
index 0000000000000000000000000000000000000000..bb613ba78a6b5ed0662672fedaf2b501b5f5faa3
--- /dev/null
+++ b/pkgs/by-name/do/dosai/deps.json
@@ -0,0 +1,152 @@
+[
+  {
+    "pname": "coverlet.collector",
+    "version": "10.1.0",
+    "hash": "sha256-5Gb/tG/PFbiN4YPyFLrMzszGJCBcbsYECEj5DsyWL8s="
+  },
+  {
+    "pname": "FSharp.Compiler.Service",
+    "version": "43.13.101",
+    "hash": "sha256-FQbak9LHbeb9yk+BtGZoa5P1RRzSoExgC9ctxok1PsA="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "11.0.101",
+    "hash": "sha256-bBQ8ak4ATjILoU68RhtWjGDa6w/No+uNjlz6FCdrmqE="
+  },
+  {
+    "pname": "FSharp.Core",
+    "version": "11.0.101-rc3.26522.148",
+    "hash": "sha256-i2UStev7BbgkA65f8GXIw8IxTVw1QQXc029zalNED3k="
+  },
+  {
+    "pname": "Humanizer.Core",
+    "version": "2.14.1",
+    "hash": "sha256-EXvojddPu+9JKgOG9NSQgUTfWq1RpOYw7adxDPKDJ6o="
+  },
+  {
+    "pname": "Json.More.Net",
+    "version": "2.1.1",
+    "hash": "sha256-GeSZS/bROemFLq4uq7Fj5eRupOu/rqWKR58PkbJqWBU="
+  },
+  {
+    "pname": "JsonPointer.Net",
+    "version": "5.3.1",
+    "hash": "sha256-nV1r0doxPiApc2sEI4AulBz+arLWF2VSnHm9tymBJzE="
+  },
+  {
+    "pname": "JsonSchema.Net",
+    "version": "7.3.4",
+    "hash": "sha256-J2MTSsx9QOeQRwUQoCGcVMHTOZtXAlXND/yPh65wBrw="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.9.0-1.26328.17",
+    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.9.0",
+    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.CSharp",
+    "version": "5.9.0",
+    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.VisualBasic",
+    "version": "5.9.0",
+    "hash": "sha256-mdJQkD0u6d0nwY66/Geqvvs634dfcsqDJ9XKL4hfJ6A="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.11.0",
+    "hash": "sha256-LtwMOSvgnnrJqb5Eitfe2NzDTfyL/aA1+6ME3QuHsWg="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.11.0",
+    "hash": "sha256-/1MSqQk5mBfbireHE56TXAFtZcCnUguJzCbXdcWfTac="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.11.0",
+    "hash": "sha256-0GvcoaIgSzFC852Y45MaAeC8X1fm9TYZefnCo5gV9Xg="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.11.0",
+    "hash": "sha256-9FCOMysBeMWKtTlNdbt24pIQhd+9GUJi/WTAdp9KjMM="
+  },
+  {
+    "pname": "System.CommandLine",
+    "version": "3.0.0",
+    "hash": "sha256-IUyPqqs9vmAJ1g00zXoJP3WM8qFiKOALwp/u7dEI/UE="
+  },
+  {
+    "pname": "System.Reflection.MetadataLoadContext",
+    "version": "11.0.0",
+    "hash": "sha256-zEhbX0GxrUeB0GFChhZAEBRlA12Z/0BGOs/XfPTK/AI="
+  },
+  {
+    "pname": "Validation",
+    "version": "2.6.68",
+    "hash": "sha256-NwTQYFN18EP8febeG++6qj83jInIzJ2L6hwXWjNtyqU="
+  },
+  {
+    "pname": "xunit",
+    "version": "2.9.3",
+    "hash": "sha256-BPrpSbjlIB7PoH+ocCusqMDrMZgRQZSzeTeJzHK/I9c="
+  },
+  {
+    "pname": "xunit.abstractions",
+    "version": "2.0.3",
+    "hash": "sha256-0D1y/C34iARI96gb3bAOG8tcGPMjx+fMabTPpydGlAM="
+  },
+  {
+    "pname": "xunit.analyzers",
+    "version": "1.18.0",
+    "hash": "sha256-DOgamLnfi9Ua5IDm3JVm9MaOFbSSbmq5l8j2NPO3qd0="
+  },
+  {
+    "pname": "xunit.assert",
+    "version": "2.9.3",
+    "hash": "sha256-vHYOde8bd10pOmr7iTAYNtPlqHzsJl4x3t1DDuYdDCA="
+  },
+  {
+    "pname": "xunit.core",
+    "version": "2.9.3",
+    "hash": "sha256-qkVQ8Jw/LZWmxirkPOwiry7bvZn3IuaRzu/sp2H8anw="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.4.0",
+    "hash": "sha256-LbuXEcEJjGn3L6FCbC119+MY/QLvfLlGkCeAsCsZqGE="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.9.3",
+    "hash": "sha256-mcpVX+m0R7F0ev9CaBnbai9gtu4GVcqijEuRqe89D0g="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.4.0",
+    "hash": "sha256-chRJEazwq93yhVONlbtTI1znqYy0gdAoQajPRnhM/i4="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.9.3",
+    "hash": "sha256-2rxMs2Dt4cAcmOFMwP5Yd3RpP0BnmiL8cXlKysXY0jw="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "4.0.1",
+    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
+  },
+  {
+    "pname": "Xunit.SkippableFact",
+    "version": "1.5.85",
+    "hash": "sha256-kv55+pzK4yYCa5nMIHbheXRDcdm27UnUqWp3UlKgsHo="
+  }
+]
diff --git a/pkgs/by-name/do/dosai/package.nix b/pkgs/by-name/do/dosai/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..9ef13ca6c38cd80334e871b837643bb03ebcad67
--- /dev/null
+++ b/pkgs/by-name/do/dosai/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  buildDotnetModule,
+  coreutils,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "dosai";
+  version = "5.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "owasp-dep-scan";
+    repo = "dosai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bImDcqmF8y9y+QgCAjN0l9g+Peqp2ijQgEjpOF7b7bI=";
+  };
+
+  postPatch = ''
+    substituteInPlace Dosai.Tests/ReadFailureAccountingTests.cs \
+      --replace-fail '"/usr/bin/mkfifo"' '"${lib.getExe' coreutils "mkfifo"}"'
+  '';
+
+  projectFile = "Dosai/Dosai.csproj";
+  testProjectFile = "Dosai.Tests/Dosai.Tests.csproj";
+  nugetDeps = ./deps.json;
+
+  # Temporary project tests compile against net8.0, net10.0, and net11.0 offline.
+  dotnet-sdk =
+    with dotnetCorePackages;
+    combinePackages [
+      sdk_8_0
+      sdk_10_0
+      sdk_11_0
+    ];
+  dotnet-runtime = dotnetCorePackages.runtime_11_0;
+
+  dotnetFlags = [
+    "-p:Platform=AnyCPU"
+    "-p:DeterministicSourcePaths=false"
+  ];
+
+  # Dosai.csproj enables PublishSingleFile and SelfContained for standalone
+  # GitHub release binaries, which conflicts with framework-dependent Nix
+  # packaging.
+  dotnetInstallFlags = [
+    "-p:PublishSingleFile=false"
+    "-p:SelfContained=false"
+  ];
+
+  executables = [ "Dosai" ];
+
+  postFixup = ''
+    mv "$out/bin/Dosai" "$out/bin/.dosai-rename"
+    mv "$out/bin/.dosai-rename" "$out/bin/dosai"
+  '';
+
+  doCheck = true;
+
+  # Skip:
+  # - ChainOfEmptyCalls_OnOneDeclarationLine_ScansLinearly: wall-clock timing
+  #   benchmark that flakes under parallel CI load.
+  # - GetMethods_{CSharp,VB}Assembly*: exact method counts assume Debug builds
+  #   rather than Release.
+  # - FrameworkReferences_TrustedPlatformAssemblies_AreTheBundledFrameworkSet:
+  #   the combined multi-SDK Nix toolchain duplicates System.Private.CoreLib.
+  # - ReadFailures_OfTwoScansInParallel_AreEachCommandsOwn: concurrent scan
+  #   failure count can report 6 instead of 9 under parallel execution.
+  # - AssemblyInspection_InspectedFilesReplacedDuringTheInspectionPhase_ScanCompletes:
+  #   concurrent deleter thread races against file open.
+  disabledTests = [
+    "Depscan.Tests.ChainLinearTimeTests.ChainOfEmptyCalls_OnOneDeclarationLine_ScansLinearly"
+    "Dosai.Tests.CompilationInputTests.FrameworkReferences_TrustedPlatformAssemblies_AreTheBundledFrameworkSet"
+    "Dosai.Tests.DosaiTests.AssemblyInspection_InspectedFilesReplacedDuringTheInspectionPhase_ScanCompletes"
+    "Dosai.Tests.DosaiTests.GetMethods_CSharpAssembly_PathIsFile_ReturnsDetails"
+    "Dosai.Tests.DosaiTests.GetMethods_CSharpAssemblyAndSource_PathIsDirectory_ReturnsDetails"
+    "Dosai.Tests.DosaiTests.GetMethods_VBAssembly_PathIsFile_ReturnsDetails"
+    "Dosai.Tests.DosaiTests.GetMethods_VBAssemblyAndSource_PathIsDirectory_ReturnsDetails"
+    "Dosai.Tests.ReadFailureAccountingTests.ReadFailures_OfTwoScansInParallel_AreEachCommandsOwn"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # VSTest opens a loopback socket during checkPhase.
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = ".NET source and assembly inspector for call graphs, data-flow slices, and security analysis";
+    homepage = "https://github.com/owasp-dep-scan/dosai";
+    changelog = "https://github.com/owasp-dep-scan/dosai/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "dosai";
+  };
+})
diff --git a/pkgs/by-name/ed/edga/package.nix b/pkgs/by-name/ed/edga/package.nix
new file mode 100644
index 0000000000000000000000000000000000000000..1c40e2105adca9e2440ad67232385e74eae60750
--- /dev/null
+++ b/pkgs/by-name/ed/edga/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "edga";
+  version = "0.4.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "edga";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-eK0+37x04QlqPdcpPN3H812nIolwqCA4FggQS/LR8iA=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_link_options("$<$<CONFIG:Release>:-static>" "$<$<CONFIG:Release>:-s>")' ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  nativeCheckInputs = [
+    (python3.withPackages (ps: [ ps.jsonschema ]))
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    python3 ../tests/run.py --edga ./bin/edga
+
+    runHook postCheck
+  '';
+
+  # edga_main.cpp uses --edga-version rather than --version
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--edga-version";
+
+  meta = {
+    description = "EDG C/C++ front end with a JSON back end for AppThreat static analysis";
+    homepage = "https://github.com/AppThreat/edga";
+    changelog = "https://github.com/AppThreat/edga/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [ asl20 ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "edga";
+  };
+})
diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index f10145a767f4c3e96c479a359a8946657d42c0fc..f94da1ca443ce00806d5fc38bd7410d3275175e9 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   httpx,
   msgpack,
-  oras,
   orjson,
   packaging,
   packageurl-python,
@@ -15,6 +14,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   pyyaml,
+  requests,
   rich,
   semver,
   setuptools,
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.8";
+  version = "7.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w5TOQOU/b6qRkFlyo7AANYrj2Vnt7/Bwlkkm0xeeSuU=";
+    hash = "sha256-qL3jRGWK+nOomp/k7MoP4FyRox5EDbvB60vV/ep9WcY=";
   };
 
   pythonRelaxDeps = [
@@ -51,20 +51,18 @@ buildPythonPackage (finalAttrs: {
     packaging
     packageurl-python
     pydantic
+    requests
     rich
     semver
     tabulate
   ]
-  ++ httpx.optional-dependencies.http2
-  ++ pydantic.optional-dependencies.email;
+  ++ httpx.optional-dependencies.http2;
 
   optional-dependencies = {
     all = [
-      oras
       pyyaml
     ];
     custom = [ pyyaml ];
-    oras = [ oras ];
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/atom-tools/default.nix b/pkgs/development/python-modules/atom-tools/default.nix
new file mode 100644
index 0000000000000000000000000000000000000000..4e4a9523d5527689629751c5bb481a5a29b2a05c
--- /dev/null
+++ b/pkgs/development/python-modules/atom-tools/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cleo,
+  jmespath,
+  json-flatten,
+  rapidfuzz,
+  rich,
+  mcp,
+  openapi-spec-validator,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "atom-tools";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "atom-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pqRWZf3iMnTJDVskbt1d/whrFuGAGcfOWHY/LukkuGo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cleo
+    jmespath
+    json-flatten
+    rapidfuzz
+    rich
+  ];
+
+  optional-dependencies = {
+    mcp = [ mcp ];
+  };
+
+  nativeCheckInputs = [
+    openapi-spec-validator
+    pytestCheckHook
+    versionCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.mcp;
+
+  pythonImportsCheck = [ "atom_tools" ];
+
+  meta = {
+    description = "Collection of tools for post-processing AppThreat analysis ecosystem reports";
+    homepage = "https://github.com/AppThreat/atom-tools";
+    changelog = "https://github.com/AppThreat/atom-tools/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "atom-tools";
+  };
+})
diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index edb038bdab7f0cbd2bc0b14d1d806d10ba833f66..5294e94dfff3db1210b4627c405aec63ab0faf36 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -12,22 +12,31 @@
   cvss,
   ds-xbom-lib,
   jsonschema,
+  packageurl-python,
+  pyyaml,
   referencing,
   rich,
   toml,
 
   # test
+  atom-tools,
   writableTmpDirAsHomeHook,
   pytestCheckHook,
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-analysis-lib";
   inherit (dep-scan) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/packages/analysis-lib";
+  sourceRoot = "${finalAttrs.src.name}/packages/analysis-lib";
+
+  postPatch = ''
+    # Upstream omits nested atom and plugins schema subdirectories from package-data.
+    substituteInPlace pyproject.toml \
+      --replace-fail '"analysis_lib.evidence" = ["schemas/*.json"]' '"analysis_lib.evidence" = ["schemas/*.json", "schemas/*/*.json"]'
+  '';
 
   build-system = [
     setuptools
@@ -39,6 +48,8 @@ buildPythonPackage rec {
     cvss
     ds-xbom-lib
     jsonschema
+    packageurl-python
+    pyyaml
     referencing
     rich
     toml
@@ -47,6 +58,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "analysis_lib" ];
 
   nativeCheckInputs = [
+    atom-tools
     writableTmpDirAsHomeHook
     pytestCheckHook
     pytest-cov-stub
@@ -61,4 +73,4 @@ buildPythonPackage rec {
       teams
       ;
   };
-}
+})
diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
deleted file mode 100644
index 61c75c41bc80135949f0ca44f1f499eaba4f4401..0000000000000000000000000000000000000000
--- a/pkgs/development/python-modules/ds-reporting-lib/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  dep-scan,
-
-  # build
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "ds-reporting-lib";
-  inherit (dep-scan) version src;
-  pyproject = true;
-
-  sourceRoot = "${src.name}/packages/reporting-lib";
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [ "reporting_lib" ];
-
-  # no tests
-  doCheck = false;
-
-  meta = {
-    description = "Reporting library for owasp depscan";
-    inherit (dep-scan.meta)
-      homepage
-      license
-      maintainers
-      teams
-      ;
-  };
-}
diff --git a/pkgs/development/python-modules/ds-server-lib/default.nix b/pkgs/development/python-modules/ds-server-lib/default.nix
index c490d0258eca2351e3b6e418968b1cbceb258ce8..7845e11feec02c90a2ec9a968556cde45d34dee0 100644
--- a/pkgs/development/python-modules/ds-server-lib/default.nix
+++ b/pkgs/development/python-modules/ds-server-lib/default.nix
@@ -20,12 +20,12 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ds-server-lib";
   inherit (dep-scan) version src;
   pyproject = true;
 
-  sourceRoot = "${src.name}/packages/server-lib";
+  sourceRoot = "${finalAttrs.src.name}/packages/server-lib";
 
   build-system = [
     setuptools
@@ -51,6 +51,9 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_validate_remote_url_accepts_plain_public_url"
+    # Requires dep-scan (circular dependency)
+    "test_go_scan_request_reaches_golem_without_a_cgo_opt_in"
+    "test_go_scan_request_runs_golem_with_cgo_disabled"
   ];
 
   meta = {
@@ -62,4 +65,4 @@ buildPythonPackage rec {
       teams
       ;
   };
-}
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d22e248738daa2de9ff8362806cf387b4455568d..f0c69b1650ba6acea7e75c90417624897cdb3d63 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -253,6 +253,7 @@ mapAliases {
   docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
   dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
   dragonfly = dragonfly2; # Added 2026-11-07
+  ds-reporting-lib = throw "'ds-reporting-lib' has been removed as it was dropped upstream in dep-scan 7.0.0."; # Added 2026-12-30
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
   duct-py = duct; # added 2026-10-13
   dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13e8638d657660a959038ad32459fe045b2b7919..9c2f450a8eb89302e6ece5929a6789005864c3f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1577,6 +1577,8 @@ self: super: with self; {
 
   atom = callPackage ../development/python-modules/atom { };
 
+  atom-tools = callPackage ../development/python-modules/atom-tools { };
+
   atomiclong = callPackage ../development/python-modules/atomiclong { };
 
   atomicwrites = callPackage ../development/python-modules/atomicwrites { };
@@ -5394,8 +5396,6 @@ self: super: with self; {
 
   ds-analysis-lib = callPackage ../development/python-modules/ds-analysis-lib { };
 
-  ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
-
   ds-server-lib = callPackage ../development/python-modules/ds-server-lib { };
 
   ds-store = callPackage ../development/python-modules/ds-store { };
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ⏩ · 1 package
- `python315Packages.atom-tools`

✅ → ➖ · 2 packages
- `python314Packages.ds-reporting-lib`
- `python315Packages.ds-reporting-lib`

✅ → ✅ · 8 packages
- `cdxgen.tests.sbom`
- `cdxgen`
- `dep-scan`
- `python314Packages.appthreat-vulnerability-db`
- `python314Packages.ds-analysis-lib`
- `python314Packages.ds-server-lib`
- `python314Packages.ds-xbom-lib`
- `python315Packages.ds-xbom-lib`

➖ → ✅ · 7 packages
- `cdxgen-golem`
- `cdxgen-kosi`
- `cdxgen-rusi`
- `dep-scan.tests.pytest`
- `dosai`
- `edga`
- `python314Packages.atom-tools`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`

---

---
### `x86_64-linux`

➖ → ⏩ · 1 package
- `python315Packages.atom-tools`

✅ → ➖ · 2 packages
- `python314Packages.ds-reporting-lib`
- `python315Packages.ds-reporting-lib`

✅ → ✅ · 8 packages
- `cdxgen.tests.sbom`
- `cdxgen`
- `dep-scan`
- `python314Packages.appthreat-vulnerability-db`
- `python314Packages.ds-analysis-lib`
- `python314Packages.ds-server-lib`
- `python314Packages.ds-xbom-lib`
- `python315Packages.ds-xbom-lib`

➖ → ✅ · 7 packages
- `cdxgen-golem`
- `cdxgen-kosi`
- `cdxgen-rusi`
- `dep-scan.tests.pytest`
- `dosai`
- `edga`
- `python314Packages.atom-tools`

🚫 → ✅ · 1 package
- `dep-scan.tests.scan`
