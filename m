From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] adding to bcc'
Date: Thu, 14 Feb 2019 10:25:35 +0000
Message-ID: <55755.patch.15434f0728f1@nixpkgs.nixlore.dev>
In-Reply-To: <55755@nixpkgs.nixlore.dev>
References: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755/commits/15434f0728f1cd42b61b773139437498267dbd7b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bcc/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
index d66c5dad7716..fbabf45c8f2c 100644
--- a/pkgs/os-specific/linux/bcc/default.nix
+++ b/pkgs/os-specific/linux/bcc/default.nix
@@ -70,6 +70,27 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   meta = with stdenv.lib; {
+
+    # TODO adapt my own config
+  #bpfConfigStructured = {
+  #  #prev.pkgs.linuxPackages.bcc.kernelExtraConfig or
+  #  BPF = yes;
+  #  BPF_JIT_ALWAYS_ON = yes;
+  #  NETFILTER_XTABLES = yes;
+  #  NETFILTER_XT_MATCH_BPF = yes;
+  #  BPF_SYSCALL = yes;
+  #  NET_CLS_BPF = yes;
+  #  NET_ACT_BPF = yes;
+  #  HAVE_EBPF_JIT = yes;
+  #  BPF_JIT = yes;
+  #  BPF_EVENTS = yes;
+  #  KPROBES                = yes;
+  #  KPROBES_ON_FTRACE      = yes;
+  #  HAVE_KPROBES           = yes;
+  #  HAVE_KPROBES_ON_FTRACE = yes;
+  #  KPROBE_EVENTS          = yes;
+  #};
+    requiredKernelConfig = [ (stdenv.lib.kernel.isEnabled "OPENVSWITCH") ];
     description = "Dynamic Tracing Tools for Linux";
     homepage = https://iovisor.github.io/bcc/;
     license = licenses.asl20;
