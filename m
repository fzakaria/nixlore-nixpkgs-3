From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 18:38:52 +0000
Message-ID: <22707.patch.11435d2a75b6@nixpkgs.nixlore.dev>
In-Reply-To: <22707@nixpkgs.nixlore.dev>
References: <22707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22707/commits/11435d2a75b68f797c0afaba7f6888642967a8d1
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/worker/.default.nix.swn | Bin 0 -> 12288 bytes
 pkgs/applications/misc/worker/default.nix     |  19 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/applications/misc/worker/.default.nix.swn
 create mode 100644 pkgs/applications/misc/worker/default.nix

diff --git a/pkgs/applications/misc/worker/.default.nix.swn b/pkgs/applications/misc/worker/.default.nix.swn
new file mode 100644
index 0000000000000000000000000000000000000000..80082a4bd77282492d75af1bd6a82fc9918846c6
GIT binary patch
literal 12288
zcmYc?2=nw+u+TGLU|?VnU|=}1YC%M+h91Mx8U}{El>GA4ykd|HUYwU%kxy6^14A9u
zK>fVTih}I)Vtp`?SWu9YnVeXXnV(mzpPN~ntY4mAl$~0npOTuESejF!mzP<A*ZNV(
z(GVC70ir^Hm%-S`5S-POl@t|(g+htaHL7Sd1V%$(Gz3ONU^E0qLtr!nMnhmU1V%$(
zc!WSn0V6{_0|NsS)H}jZnh}kLa!0Ar5Eu=C(GVC7fzc2c4S~@R7!85Z5Eu=C(GVC7
zfzc2c4S^vT0*NUM3~js&4DWa$^Z&5^|9yT2hI{-B3`h7G7&h`VFwEg+V3^I%z|h6d
zz+lAB!0?`rf#D4w1H)@R28M%t3=9YO7#NoEF)#%2F);A)F))1QWnlOKGj|Av%czq_
zLtr!nMnhmU1V%$(Gz3ONU^E0qLtr!nMnhm|hd?butu=#!LQZCKYF=?_v4Sm(sh3`m
zV+4}Q$j?nJNK8*vuvJjXC@Cqh($_C9FV{=T&(BRQO3X_yF3&H@NzqG5)lbeXhON}j
z%u7kF(90;v%~1lGk&;@RT$EV=TG0(MCQ+fJJYTmUF)vjiEi)%oAvZBEF+H_Np**uB
zLm@GxEHN)RH3cq}Sx}k-UJR~~mYP^nT9jI>WX+J9T9T+>3(-+rl9HNNrk9hMWUWxm
zz>rj$nUms~S5R64@($Qc(6VxCg=mF}{GxP_x(Gu<g;;9_h~JAd5{*pFK<+ZEs5CIj
zN=Y*_C{H)as!Yzz%P}*vFsev5sVXbTNXfD=NVBL&FE%pEEHE+6EKJYNEh`86ue2x!
zq@U>ENy#tI%gIknDb`o1&P&Wqt<_bjE=w&c&dkrN)hkIX(o3&WvSuhQN>;E{NJ}kA
z&H!0Z&A_0b096ID%~;Pu&lGGu$Ow=KWSKljCnQ92vt3e)GRq)=SCpCz3Y}_DSm-D~
P!b}GoB02~=YONRm;j`&Z

literal 0
HcmV?d00001

diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
new file mode 100644
index 000000000000..e5701c63b514
--- /dev/null
+++ b/pkgs/applications/misc/worker/default.nix
@@ -0,0 +1,19 @@
+{pkgs, stdenv, xorg, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "worker";
+  version = "3.8.5";
+
+src = fetchurl {
+  url = "http://www.boomerangsworld.de/cms/worker/downloads/${name}-${version}.tar.gz";
+  sha256 = "1xy02jdf60wg2jycinl6682xg4zvphdj80f8xgs26ip45iqgkmvw";
+};
+
+buildInputs = with pkgs; [ xorg.libX11 ];
+
+meta = with stdenv.lib; {
+  description = "a two-pane file manager with advanced file manipulation features";
+  homepage = "http://www.boomerangsworld.de/cms/worker/index.html";
+  licenses = license.gpl2;
+};
+}
