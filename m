From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! openmodelica: upgrade to 1.13.0
Date: Sun, 20 Jan 2019 19:29:22 +0000
Message-ID: <54383.patch.8443049ab84b@nixpkgs.nixlore.dev>
In-Reply-To: <54383@nixpkgs.nixlore.dev>
References: <54383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54383/commits/8443049ab84b43e88cdd4d709119d945aaf96c19
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/openmodelica/src-libs-git.nix        | 171 +++++++++++-------
 .../misc/openmodelica/src-libs-svn.nix        |   2 +-
 .../science/misc/openmodelica/src-main.nix    |   6 +-
 .../misc/openmodelica/update-src-libs-git.sh  |   5 +-
 .../misc/openmodelica/update-src-libs-svn.sh  |   3 +-
 5 files changed, 113 insertions(+), 74 deletions(-)

diff --git a/pkgs/applications/science/misc/openmodelica/src-libs-git.nix b/pkgs/applications/science/misc/openmodelica/src-libs-git.nix
index aae5ab321fbe..dd0ce2c2a5ff 100644
--- a/pkgs/applications/science/misc/openmodelica/src-libs-git.nix
+++ b/pkgs/applications/science/misc/openmodelica/src-libs-git.nix
@@ -1,71 +1,112 @@
 [
-{ url = "https://github.com/modelica-3rdparty/ADGenKinetics.git"; rev = "42428db6e84bcde28543a3bba9bccee581309bb1"; sha256="14l005jwj1wz35gq8xlbzfz0bpsx99rs4q3dxkfh76yhnv1jh9h3"; }
-{ url = "https://github.com/modelica-3rdparty/ADMSL.git"; rev = "ed0305603f86b46d9af03e7d37dcb8b6704915b4"; sha256="15b0nqxyh8444az56ydjn594jikdl1ina5wamabk3nzm1yx218cl"; }
-{ url = "https://github.com/iea-annex60/modelica-annex60.git"; rev = "8015a01591bb24d219f57e7b69cdfcde66e39b47"; sha256="05k4pa007a6p628fq1xac0cfv8g8dnpy2bgy8h99rqpmlaa072z7"; }
-{ url = "https://github.com/OpenModelica/BioChem.git"; rev = "b5f3cb999f3cfad2bbb6fb429b496f61ecf2f628"; sha256="1l52dg888vwx4668spn59hqvfkpl9g06g8n2cdxiap7lvsyh6w9x"; }
-{ url = "https://github.com/modelica-3rdparty/BondGraph.git"; rev = "20c23e60d12989bd4668ccac47659d82d39d29cc"; sha256="1i9cmiy1ya04h2ld0gy0x2gvdrfksl66fmcrgdm1vpsnbb6pviv9"; }
-{ url = "https://github.com/modelica-3rdparty/BondLib.git"; rev = "df7a40fe612617da22e27d39edfa4b27d65f23d0"; sha256="005djwxd568zyk3ndss9hv165dci9x0dgjmcdjhnqmsap3w83hlz"; }
-{ url = "https://github.com/modelica-3rdparty/BrineProp.git"; rev = "fed013cdeec0fb9552964376b575a8e3635539ab"; sha256="020hm2q65d5iv3h8b3lhgl6j930vi2pbh4lvxv3b3k7i9z02q43a"; }
-{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "ef89361cc8673b077b9221efbf78aa63b4d7babd"; sha256="04gclknhl2f5z7w9fsbhwawisd0ibmvwpplx0siqwzvjx7nsmdg4"; }
-{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "444aa231f423b8d04225bf8672e3212d089fbfe4"; sha256="0q754mlkwqj0jcqsmxksvcz4ak2i86f9s41fhffh5jvra27cvq01"; }
-{ url = "https://github.com/modelica-3rdparty/Chemical.git"; rev = "aa2642608e587ddb6897e8c3ffabb3aa099510bd"; sha256="0y46spcb6rw0jpj4v20nlw8xlvi5kypij46f1msvwgr7dfgy4gl4"; }
-{ url = "https://github.com/modelica-3rdparty/ComplexLib.git"; rev = "0b78942ee4fa95ae71347a0d552dd869fdf4c708"; sha256="18llf5ccrq3b0f4cjznfycskwf78pik8370xv45w9gb51gamszrn"; }
-{ url = "https://github.com/lochel/ConPNlib.git"; rev = "bbf6e9711665d55e5a8cf2f7235fa013c2315104"; sha256="0g3ll44sn2ff14qxwdyakw9h5b8b7vzabxp8cb8km16wcdqzgcxx"; }
-{ url = "https://github.com/modelica-3rdparty/DESLib.git"; rev = "7a473d8d16b118c3ea05761c6f43b17fd9838e4e"; sha256="19f2121n8rdc9svcjk8irivsd9wqcb9ai9jx72s2r85fkbvm8jc3"; }
-{ url = "https://github.com/modelica-3rdparty/ExtendedPetriNets.git"; rev = "2f4eac0651c1ab0ed56b75ec61424e0ef15181d3"; sha256="0wwj756pg33qwb90ycbfkrk5xsiwsbrqvq3i16i4pisi21vl6jk9"; }
-{ url = "https://github.com/modelica-3rdparty/ExternData.git"; rev = "396164fa708cc7c7e64da55ac0b3cba23939f790"; sha256="09052qmv91a9wawsl93b5b3q47awrxhnsbb9mrv39kpnwygfh7dq"; }
-{ url = "https://github.com/modelica/ExternalMedia.git"; rev = "1b77869b31dc3509defeccb1236db4b05d2f6f5b"; sha256="05sszn4bn8r78syydyjq8csn9xv4az56mm9lrarqykqdh78pvlqp"; }
-{ url = "https://github.com/kdavies4/FCSys.git"; rev = "cb4b17f34313b9d8f2d4223d5365684b4dc1ab65"; sha256="114p7ja6b3fwlkvkkjhbx78fxc7v4af2sbs783hkdga86m1v4ib6"; }
-{ url = "https://github.com/modelica-3rdparty/FastBuildings.git"; rev = "1f5cfebc2f42c13e272bff639ffa3449d5740bf7"; sha256="0sry1n2pliddz0pjv8dp899fx98f16n1arc8zvq36k5grvi52fby"; }
-{ url = "https://github.com/modelica-3rdparty/FaultTriggering.git"; rev = "10c226b7e5b2af901b356ac437c90d6616a6e9a4"; sha256="0a9j18qjwigq11nghl97syxa9bscs1aj6vwpkldh50csnj5h6g2s"; }
-{ url = "https://github.com/modelica-3rdparty/FuzzyControl.git"; rev = "19ff67ff129a440482cc85f216f287b05ea6ec0d"; sha256="0ijcqns7pijsavijn4wlrdsz64k5ks626sly7r28wvrk9af2m2cx"; }
-{ url = "https://github.com/modelica-3rdparty/HelmholtzMedia.git"; rev = "e54fcd0e436d65c85de6c6b935983e363cdc9f6c"; sha256="05afh0379fx4mjjn7jb8j5p4am6qi62hjxvasb38b6fcp9rnysn4"; }
-{ url = "https://github.com/modelica-3rdparty/IdealizedContact.git"; rev = "8ebac550d913f6d2b3af4d1aea5044e72c7eb6b0"; sha256="03gh2a7hf44clshwkiyz786w847hmyr3bicdqd9969fbirgcqn6m"; }
-{ url = "https://github.com/modelica-3rdparty/IndustrialControlSystems.git"; rev = "6a2414307d5998c6d081efe803c2b575a532b3ba"; sha256="09la9h07x8bkh7zhrwykgj1467qdryjvxhvnnm8qvsim0dl9inc4"; }
-{ url = "https://github.com/modelica-3rdparty/LinearMPC.git"; rev = "1e91a5dcaa662cd30c5b09a9d0267289703f933b"; sha256="12094fqmwi65h0mc65b96krbj6b8dgn6jiww3fnv6khglb21kwvd"; }
-{ url = "https://github.com/modelica/Modelica.git"; rev = "refs/tags/v1.6"; sha256="106w83ylgbxf63wr7p9z5q8vqz2qcsaw0zwaad7d3saq6rdbj30c"; }
+{ url = "https://github.com/modelica-3rdparty/ADGenKinetics.git"; rev = "9bdfd968c5b85609956aa9929be8a6b8027b22cf"; sha256="1zd4fa2qhxhrx3zw73pqbg3slfi1l8ysfp17mc9n551613y73fvb"; }
+{ url = "https://github.com/modelica-3rdparty/ADMSL.git"; rev = "ed0305603f86b46d9af03e7d37dcb8b6704915b4"; sha256="04jbn7rgp4fdl2j77icl9rgnazmawxs6f000g9g06q3q0n1lsa2w"; }
+{ url = "https://github.com/modelica-3rdparty/AdvancedNoise.git"; rev = "7036d6f8a372147b1298502df9c12e1d1d70876f"; sha256="03wg6kms6faxj3f5lzd23fs1zl69pjhaz7pl1d4fa5xpqlgnxsx4"; }
+{ url = "https://github.com/RWTH-EBC/AixLib.git"; rev = "f7212bda66f6abcdf94535be5602c549792e2d22"; sha256="0mjlimdcf8p0142x0igfxngmr7h2mascnizzi2l3qf991v1s6nmx"; }
+{ url = "https://github.com/RWTH-EBC/AixLib.git"; rev = "refs/tags/v0.4.0"; sha256="0dw34mjq29n55xh51g1c9a9d0d8gbpn16gj309dfxn4v2hbnfvzx"; }
+{ url = "https://github.com/ibpsa/modelica.git"; rev = "ab689f7167be27819c9eec4af4081b4d46f7813a"; sha256="0wmj5f51165g1a1hn94a9ab07an91swr6rzhin0wx7p4wsnf4hsh"; }
+{ url = "https://github.com/ibpsa/modelica.git"; rev = "refs/tags/v1.0.0"; sha256="0xw29gzkqc9nxxav8a1kw2z3chb42ybnv39xnj9ppnwln10wfm9f"; }
+{ url = "https://github.com/OpenModelica/BioChem.git"; rev = "b5f3cb999f3cfad2bbb6fb429b496f61ecf2f628"; sha256="0b46hi39ip5b37ihvxb1kmp7nk73330clynasgyqvyyz5ad5xyg6"; }
+{ url = "https://github.com/modelica-3rdparty/BondGraph.git"; rev = "20c23e60d12989bd4668ccac47659d82d39d29cc"; sha256="0yrkk708v4bvf423xb4zgpmnaj8qhq5primdg758ayddgli23wa9"; }
+{ url = "https://github.com/modelica-3rdparty/BondLib.git"; rev = "df7a40fe612617da22e27d39edfa4b27d65f23d0"; sha256="0y09w4k3k9m0dqmphy8qmbn5r38lzpyrl68c7v7in2n5zpcx0w7p"; }
+{ url = "https://github.com/modelica-3rdparty/BrineProp.git"; rev = "954ae654fe7a84177e6220465ed8af5d39628823"; sha256="0zwd552g1q2kz7svld0sgwh29jk3i9zkfqp1821ny33qza5n8nkg"; }
+{ url = "https://github.com/modelica-3rdparty/BuildingSystems.git"; rev = "d278a0423336c212e9336107f596a27ab82d846f"; sha256="1f8a0j1cb5c28q3zavn2c6n12v7iv90ns957hiq15rqcsh3a7cdq"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "c1dfc20296558fa4eeb11cb07e8be75ffc579588"; sha256="04k8i9fm37fifgg8k5cqdywapqzbd2xpj4gw72vw406fw1lgliwz"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "v1.4_build1"; sha256="1pzv1jkbhndi6w83xmv0w12kxzg7yalqs5ilgp377flqm9qcxyv7"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "v1.5+build.3"; sha256="151a58mapvcdwh3yh6p8v5prar28qrkkc10x90h9qkqmq8xanlrf"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "v1.6+build.1"; sha256="0qkgjgiqbyqr46ivyabhm7hf0hrbswj4iz4d6vsx6szxkc6x0g05"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "refs/tags/v2.0.0"; sha256="0gd1mh6nyd6d0x4zppc65i1c81i69vqjm2vg65aywy6x69y77ryj"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "refs/tags/v2.1.0"; sha256="0nay8ydlmcxj9ijwlkag64padpzpz9wq3ps315s6gfyvdlwk3m4x"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "refs/tags/v3.0.0"; sha256="0021gpk7bnxnzmgvi4lp920shdcmalkj3klcg16ri0lgr4pq5mqn"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "refs/tags/v4.0.0"; sha256="0hyv6qkb3hb9lnazbdkq944vzhbqck3zfl7vk23y028l5p4054h5"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "refs/tags/v5.0.1"; sha256="14qknlmmrwvdbfga1ldcl3p5b59zx8wvj4iy53gkx5hx3yxfqwma"; }
+{ url = "https://github.com/lbl-srg/modelica-buildings.git"; rev = "refs/tags/v5.1.0"; sha256="0gwwa4nq4dwg7gsxa83k2sl9k7cydcs6m740lmb0399fds0m78fx"; }
+{ url = "https://github.com/modelica-3rdparty/Chemical.git"; rev = "7b8e10c50f845fc6819bf36caa5bb1a33bf87cb9"; sha256="0jxbwqig15ni6hy3bis003fj3v29sh5bq7qpb10g7r79pprg1g0g"; }
+{ url = "https://github.com/modelica-3rdparty/ComplexLib.git"; rev = "0b78942ee4fa95ae71347a0d552dd869fdf4c708"; sha256="0f5w67wig5hbz8c051bd3jvnjadvchf4871m7ra60d2fsi1a56yj"; }
+{ url = "https://github.com/lochel/ConPNlib.git"; rev = "f635b8b4144eb46ff6711b1566c34405df58cda1"; sha256="0xb4189n2pbz6v0973rsv72dz9gd0d3plg1msh0aqx1rd8ivqg8y"; }
+{ url = "https://github.com/modelica-3rdparty/DESLib.git"; rev = "7a473d8d16b118c3ea05761c6f43b17fd9838e4e"; sha256="1miyr0zrf3j3cc9n24q68aj6h1nf1w2sk2w66bm97vpjs04dcm6i"; }
+{ url = "https://github.com/AHaumer/DriveControl.git"; rev = "b7233fd97a92867bb4ec2c3647c7f7e888398644"; sha256="0nyp1n8wrkjzfypsmjjzac0g9p4wbc1cxxr040fj20bqdg9l3h1b"; }
+{ url = "https://github.com/AHaumer/EMOTH.git"; rev = "fa890c8c2781f0c0b2f8efe955ed8a27875dd9ac"; sha256="068wvc6jvhncbgw6zvx46fiy5lm7r4330lsbb3bgrrd8pg3a32ca"; }
+{ url = "https://github.com/modelica/ElectricalEnergyStorage.git"; rev = "096db4d2411f02e0e4e07823c09ea05437e778e6"; sha256="0yyl6ydd0mjrfwyciibc1g3zg8yz9gkglmmsv2i4yd3l00sxzm2a"; }
+{ url = "https://github.com/christiankral/ElectroMechanicalDrives.git"; rev = "f41991f30765ee94faf1ebb317dd3b1e9b136d25"; sha256="00n1h4mpf06vm6np8xf6blldblwd3vyaa4164ci01fa55piwvksc"; }
+{ url = "https://github.com/modelica-3rdparty/ExtendedPetriNets.git"; rev = "2f4eac0651c1ab0ed56b75ec61424e0ef15181d3"; sha256="0mzs0azrprs1qccjy8srv55i42nx1m251nmyix9s6q3z95hqz2pg"; }
+{ url = "https://github.com/modelica-3rdparty/ExternData.git"; rev = "486e62d5b558dc273c63803ace811af2655fd318"; sha256=""; }
+{ url = "https://github.com/modelica/ExternalMedia.git"; rev = "159518edd538b64e28cd70983a9cc47730323cc4"; sha256="0qjd5fk65bln3s1jhs0cqcv54c22m6x2akbmxj09y4x0lkd1kgqn"; }
+{ url = "https://github.com/modelica-3rdparty/ExternalMemoryLib.git"; rev = "6488d5815bda23c665123baa916789e283e16d2c"; sha256="06y1i5w690b3b9x23nzls8y67fl7yd7bn4xl5j0dmyi4qx33aqda"; }
+{ url = "https://github.com/kdavies4/FCSys.git"; rev = "cb4b17f34313b9d8f2d4223d5365684b4dc1ab65"; sha256="0qxqjgd74zw8anvlx31w97m8vvn1mcwi7dfwpa29q9sbck8ghn6b"; }
+{ url = "https://github.com/open-ideas/FastBuildings.git"; rev = "1f5cfebc2f42c13e272bff639ffa3449d5740bf7"; sha256="0sry1n2pliddz0pjv8dp899fx98f16n1arc8zvq36k5grvi52fby"; }
+{ url = "https://github.com/modelica-3rdparty/FaultTriggering.git"; rev = "251892e06eb33189dc11dd254ea067041fc8150b"; sha256="16hz2bnng6qr2d6v6y3pny1wwfw7kx4kcmqr1a5wijzspr608hrn"; }
+{ url = "https://github.com/modelica-3rdparty/FeedDriveLibrary.git"; rev = "b25dd3ef582872ac6ed5f5e15cbac9e9a6df194a"; sha256="15fi9dj6zgl0fr90cwxqjbpphj0dwrrmk74hf25j6zd85w2ycqdz"; }
+{ url = "https://github.com/DLR-SR/FractionalOrder.git"; rev = "99918820e346c362c3ad52d782c8215e5deeac4c"; sha256="1pycss6fqh86frfdbdfffjhaz09fz1558f9azgckhf8drx6ry1qs"; }
+{ url = "https://github.com/modelica-3rdparty/FuzzyControl.git"; rev = "19ff67ff129a440482cc85f216f287b05ea6ec0d"; sha256="0l3hdj4hlgc8nks23z5xn859hzqrhqz3jy0207hzhf3g7gmbipfm"; }
+{ url = "https://github.com/christiankral/HanserModelica.git"; rev = "e125e3a544550ab03fba0b82dc7a969e0e67d3be"; sha256="1z6hi9rrlayh1bvzbwdsijmrcyar7dx4h9kbs06dfd527cyrhg5z"; }
+{ url = "https://github.com/modelica-3rdparty/HelmholtzMedia.git"; rev = "31a5ae702a25a9411c44976e2787a37a439d5edb"; sha256="1vwyq7ans7q84qm20mhciyivmd5w9pici0b23782k6jh7li7n55i"; }
+{ url = "https://github.com/modelica-3rdparty/IdealizedContact.git"; rev = "ae8b0397ea8207bc4327bea1e81ac09c6d4bcea9"; sha256="0r77mynrm45pzx1qhjglzzwgwr1ynqjd9nz5flprxcyg3dg0zs32"; }
+{ url = "https://github.com/modelica-3rdparty/IndustrialControlSystems.git"; rev = "c4a2a9a1974bd6dca68774e841fee2ce926e1dd2"; sha256="0vyskdjw78kwh8via1l22xjglrxw7k4ns9bjmdqdk3x8f9cync47"; }
+{ url = "https://github.com/christiankral/KeyWordIO.git"; rev = "c8feef60e8a999a8a05fc56733968cac920b0bd1"; sha256="0pisi25vkvvv8iy6rzmjdb14ccr44hmbhlh717jk5cgq9ib51j9b"; }
+{ url = "https://github.com/FishSim/LibRAS.git"; rev = "c108bf54790022c1bbf35ff9894de0d5a1c425ae"; sha256="105v9cz1krxs1082zg6nrv01ij94iczhg8ywx7zkgydk9a4m7xci"; }
+{ url = "https://github.com/modelica-3rdparty/LinearMPC.git"; rev = "c16ad1c1970ea581c51158cca0647e165dc4c3b9"; sha256="0n3i75c2qwmn6x1jzkfxxfr1701rl2l0mpk1kja3ya6azxv6n3fm"; }
+{ url = "https://github.com/jjpotterkowski/ManualTracking.git"; rev = "ab15d4cae19b5e4a1148d1d4b2a05c50864599ba"; sha256="0lprch246vkgpy1cc1nbm7zcmv5l67j7bi7frl6m4rzbhr9r7kn9"; }
+{ url = "https://github.com/modelica/Modelica.git"; rev = "refs/tags/v1.6"; sha256="1pq7v4h4chz4i7k6xqbbw353q6ygn40094svkcxajjrakb28bsqp"; }
 { url = "https://github.com/modelica/Modelica.git"; rev = "d442bcd461b8db9873e33b6141bdbd37bcff9de8"; sha256="1icnd0fxix5khnsvdhy7kmzn6lnqkggbvfrbln98a2h5zqd6s32w"; }
 { url = "https://github.com/modelica/Modelica.git"; rev = "af2a3e1597d648d6826665c89cf9eaf5c2a632bc"; sha256="0ryk0iwakdazhsjqvan41w6f9bvgl329zkqchcdg6nkidiigziwh"; }
-{ url = "https://github.com/modelica/Modelica.git"; rev = "48943d87db45a6c312b5a5789d384acde44a934b"; sha256="1hi2vkpmx734baa9m1lqzallcykhh3snd68r387gndiv96f6zx3n"; }
-{ url = "https://github.com/modelica/Modelica.git"; rev = "164af873cc5955c50f9592a7d2f3c155f703849c"; sha256="071svqwd72sy85sngbg5r22ab693c0gw2xx29gk1sqrk2nchmvia"; }
-{ url = "https://github.com/OpenModelica/modelica3d.git"; rev = "daf5669b03ad33fc6999671d1c0e7521134a282b"; sha256="1scs6v2cp2r4jz4diszwbqf9kvzf49pid50dmpsz0gfhx06j9y2v"; }
-{ url = "https://github.com/modelica-deprecated/ModelicaAdditions.git"; rev = "568db43766186826b880f9d4bfafeff25cc2c4ab"; sha256="1py5i3afxdvz1dmxxwb2mqj8kyzdhg4jnnqwl8h50akizg4i49pl"; }
-{ url = "https://github.com/xogeny/ModelicaBook.git"; rev = "0e670cfae4db653bd34ea777d6b56423e9be2c9f"; sha256="0lxh08w6nii4p5yk7c0xmfi5y4xkjkzz4hirr3kqdhdfybcwq824"; }
-{ url = "https://github.com/modelica-compliance/compliance.git"; rev = "ca5092c14bb7af4507a10700ee49181a3a3ee199"; sha256="12ja6dhwlbq412kxjdviypgchipxpsg8l0sf6r17g6lbsi19i2b6"; }
-{ url = "https://github.com/modelica-3rdparty/ModelicaDEVS.git"; rev = "a987aa9552fbbe71b2ee2e8c28958f9d213087ae"; sha256="0qcw7vw28xadim0h8kr2km09d8vdj05ibdpzcnpny9n43pm9s5hx"; }
-{ url = "https://github.com/modelica/Modelica_DeviceDrivers.git"; rev = "db912ba7e1317b8f6a776ccf9a19f69c77a9c477"; sha256="052h2lr7xgfag5fks19wbldqmb985kxlc5fzysl7c9w3fnijp0ml"; }
-{ url = "https://github.com/modelica/Modelica_EnergyStorages.git"; rev = "9f057365232364e31a31a8e525f96284b98c7de3"; sha256="195m5b3z8qgg9kih9zsdx1h8zgrm37q63890r59akka05a97j48h"; }
-{ url = "https://github.com/modelica/Modelica_LinearSystems2.git"; rev = "18916fdc485285baab12481701b53d4eb606a3f1"; sha256="0fhvdwcgk8q3z1a98l2bxv8a6dysrs4ll6xfyzpni7yq8gp4mg4q"; }
-{ url = "https://github.com/modelica/Modelica_Synchronous.git"; rev = "d0f5ee57bc7b639738e88026674a87343b33dbe1"; sha256="0l75v4d0fgf07ify0h3skh4y9pfw9gxh9hbj1lbsdgglmzlrcvbg"; }
-{ url = "https://github.com/modelica-3rdparty/MotorcycleDynamics.git"; rev = "2be2667f9936d88ffb9b8a8246c5af9ccb0b307f"; sha256="0jazwmpqpyhhgs9qdn9drmplgp2yjs0ky7wll5x9929dkgy80m6x"; }
-{ url = "https://github.com/modelica-3rdparty/NCLib.git"; rev = "ed3d72f176ac6b7031ce73be9d80101141e74a69"; sha256="1pbpv8w1lsa9vdwp7qbih8iim91ms22b01wz376b548d0x2r95la"; }
-{ url = "https://github.com/modelica-3rdparty/NeuralNetwork.git"; rev = "c44e4d1fe97fd4f86dafcd05ad3713692e3f1806"; sha256="0s1v8k71zq1s9gjlvi3zr23nwfknp4x17cxm64a0y3vsi3kahj2s"; }
-{ url = "https://github.com/DLR-SR/Noise.git"; rev = "9b57476845539e56769cf76ea0fe7bf3c7eb5d11"; sha256="0icrb63f6dm4gww2nyby9i7s7qxvhvialp36xzcgmi7nlq7crjr2"; }
-{ url = "https://github.com/modelica-3rdparty/ObjectStab.git"; rev = "2a723e0b223af50f4ffdd62f8ac901e0f87b9323"; sha256="1b6zi27slzzfbkmbcqxygsn5i5w0zkq0hfrfb72vf7mbgz07j19j"; }
-{ url = "https://github.com/cparedis/OpenHydraulics.git"; rev = "d3173d1f06f7d14c9d7c41769f143617ff03a3ad"; sha256="1hn5rcnmzcbiaqdnxfn02wddmrpj9bcdi9p680f31hbh3vb0i3r6"; }
-{ url = "https://github.com/lochel/PNlib.git"; rev = "44c7d277980b7a88b449b72edec0a56416b40fa9"; sha256="026wdhbxnzarmj8gw0as70vj8f1gwc51z38hjqpswxkl0xd6mfvp"; }
-{ url = "https://github.com/MarekMatejak/Physiolibrary.git"; rev = "49d59060f6e5b4cb68560c6d7467e84ea4318056"; sha256="0klqs2axjm3s780sq4plq4wmbf9mszz2jmq9fprgxy9pw7iszbhc"; }
-{ url = "https://github.com/dzimmer/PlanarMechanics.git"; rev = "d998a1b27355e83d2ff4849d71281a919a3234aa"; sha256="0vyq6mninn38wy2d60rk753xbkfqim2y6y31py7kq2mm170jfqf4"; }
-{ url = "https://github.com/modelica/PowerSystems.git"; rev = "7b551888089277a0dd979db636d47aba0279e8f0"; sha256="0y13f1nllc7riksnly25wmmp6mc30c1b48dbq2lr1nag6yg3blwm"; }
-{ url = "https://github.com/modelica/PowerSystems.git"; rev = "3abd48aa53bbcd3f3e2ddfa2371680febf8baf48"; sha256="1nr2nbpaxywk8cpwnk9rr2zr87mm2gb9b4plqipjdlrrkjlk9fka"; }
-{ url = "https://github.com/modelica-3rdparty/PraxisSimulationstechnik.git"; rev = "f7db177786f84033f3a50b7474988b190a1dfb46"; sha256="08bdm7k7w35kg9gkrvcn382zkwf5h3iwkkx60d5fj64j5d5klray"; }
-{ url = "https://github.com/modelica-3rdparty/QCalc.git"; rev = "af6c34dda691a9bdf7ca1de10650974b2d5cecf5"; sha256="0p0zhl27cnr492byrzib0dyn7zp5yb7wcr0spv10ngm6j90cij6y"; }
-{ url = "https://github.com/modelica-3rdparty/QSSFluidFlow.git"; rev = "d84a2c107132f2cd47ea3c3751238d69e4b1f64b"; sha256="02cdvv33pi0qlmg8n401s4cxf59l9b4ff4ixf7gwn4w4n1y9bw0g"; }
-{ url = "https://github.com/modelica-3rdparty/RealTimeCoordinationLibrary.git"; rev = "655ac1a22aa6deb04ea8e3869dd0aa9fb9540754"; sha256="19crf8pl9vpqq3pq1rhcbl49kkmnm4jrzpwrpqp8qc6dj8096za4"; }
-{ url = "https://github.com/modelica-3rdparty/ScalableTestSuite.git"; rev = "c6319908d45ac97ffb10e96cd42654bce36ffb97"; sha256="1g79d88bfmzcqvaghyyj86ajs38v0qnmjxbj8d53yp6nmgnaasx5"; }
-{ url = "https://github.com/modelica-3rdparty/Servomechanisms.git"; rev = "22e1874ef9ad46156617817c67a4fb1238621bf5"; sha256="0nwb7apayk7ba9iv27yv67wi4b934dy57kkvn0acxy393jhd8jqd"; }
-{ url = "https://openmodelica.org/git/SiemensPower.git"; rev = "73a3bfc6d2ddd72165bb0f3e7e9df48b643a5ed0"; sha256="0mvrkpkmr0bx2cvsb23syg7cs8k6a15vjf4n1hivdcigq4x8g2nc"; }
+{ url = "https://github.com/modelica/Modelica.git"; rev = "60cb4e48077fa22cc97d02e767baa83ec78aadf9"; sha256="1a0h4gwxybr6zzd7hf1r3wl7481l3zapy5s7chmdxfdg1p21882y"; }
+{ url = "https://github.com/modelica/Modelica.git"; rev = "d992c34ed978241214b4c079fb8ee6cc9e33d909"; sha256="0m3a4004gx1pf4qsygr36jmh2x3gv8pbq7vxh8qgdmm9z7adgy9h"; }
+{ url = "https://github.com/modelica/Modelica.git"; rev = "04edf76bec1b8bd961838848c3ab2d5e49b76ef3"; sha256="01g7l4jp2hrxlbv8ix0aiifrwjy76a2q5r2qkmpyfzmmksfcqbdz"; }
+{ url = "https://github.com/modelica-3rdparty/Modelica-MVEM.git"; rev = "57c7aa394d70bffe6106afb2703b92bc532a05d1"; sha256="1lhlf7gl3ahknp2wd8gdwy43lc9rszd1y3cgz1rlilvssj6s1819"; }
+{ url = "https://github.com/modelica-3rdparty/ModelicaADS.git"; rev = "56eb724769bf9296c89fc91ea9274c6b477d76fa"; sha256="0cvbw8q78vj7yf3wznpna300qfz7gy4n3sq2z23qrfnb25f9wya6"; }
+{ url = "https://github.com/modelica-deprecated/ModelicaAdditions.git"; rev = "568db43766186826b880f9d4bfafeff25cc2c4ab"; sha256="0k6gwpwm56dhfn6ylrxdb222d0pw6nd1aa4qxd9iissdivy4q169"; }
+{ url = "https://github.com/xogeny/ModelicaBook.git"; rev = "939da035afd1de28c7f27c3aa1312380455a79ba"; sha256=""; }
+{ url = "https://github.com/modelica-compliance/compliance.git"; rev = "5c13f92f061d2184167538e9c9d8d2efdd1423fa"; sha256="1ywlcddygbl9vwjs5rc1cn7gnimacymrqsqz0h1yayyans0jhmpi"; }
+{ url = "https://github.com/modelica-3rdparty/ModelicaDEVS.git"; rev = "a987aa9552fbbe71b2ee2e8c28958f9d213087ae"; sha256="1yvj29cv0q9jz1s0hvymzzhhl9wf602svl7fv0dj40hpg08rsva6"; }
+{ url = "https://github.com/modelica-3rdparty/ModelicaDFR.git"; rev = "37a441934d05330cf3d13e9ec551954d27eca84c"; sha256="13rpcs8cl9x15vi655150zmhmg1iaxpzvxrl3rqif46zpl5dhlj2"; }
+{ url = "https://github.com/modelica/Modelica_DeviceDrivers.git"; rev = "49152bc2373d09bddf6a185727fcdda8b83d18d6"; sha256="16jncd30jz60w7r0c24dslnqwd64awps0q92y10wx9b27wkmr0qq"; }
+{ url = "https://github.com/modelica/Modelica_LinearSystems2.git"; rev = "165795f8d23137e726188db21bc1229129ba5e30"; sha256="14b97znr1lfp5671r5zq40s353h9h047p3q7bpxh8sq1in8ksiks"; }
+{ url = "https://github.com/modelica/Modelica_Synchronous.git"; rev = "6a9b3145042a76638380834eb2a74fa74d8f30d6"; sha256="0k24swc3wqq85bsxa6q6wsnypwqny2gmlfpqk4kzklfl2s0k0js3"; }
+{ url = "https://github.com/modelica-3rdparty/MotorcycleDynamics.git"; rev = "2be2667f9936d88ffb9b8a8246c5af9ccb0b307f"; sha256="1hk8bjh3kbxqpdvnjkdlfcj8dj68yn0nhsw7lip8f1a5bd1i928z"; }
+{ url = "https://github.com/jwindahlModelon/MultiPhaseMixtureMedia.git"; rev = "0bda0c58af6384f8e0edf7aa7520afb369af3e38"; sha256="11bqm69504bh4h05dxlwdmjfxwls06mr49cz47kl8jmrygkfi4i2"; }
+{ url = "https://github.com/modelica-3rdparty/NCLib.git"; rev = "ed3d72f176ac6b7031ce73be9d80101141e74a69"; sha256="04ln1jgyry2jksxyw0991m7ch8rn0j2hvspqgdjrs24y5h9mdfaj"; }
+{ url = "https://github.com/modelica-3rdparty/NeuralNetwork.git"; rev = "c44e4d1fe97fd4f86dafcd05ad3713692e3f1806"; sha256="0z2rf3bv4ags896sch2qzm1gkjg133v54c12lrvdqkhghiciw5aj"; }
+{ url = "https://github.com/DLR-SR/Noise.git"; rev = "891468c5c25c39f49c785bbdb853a386a4d0e889"; sha256="0v5p1vajknrbzvj086yjbg1qpwfrlp5pg2sv9vmbkfk49nnfnsnr"; }
+{ url = "https://github.com/modelica-3rdparty/ObjectStab.git"; rev = "14a178c837390a0411613f85b11372503ee067ea"; sha256="0i2p90ib73kl897q23z3516spbyzw60brw2q542my5yzpsazm12w"; }
+{ url = "https://github.com/cparedis/OpenHydraulics.git"; rev = "3485cf4ae0449f1a76af737b7705879f8f08c14f"; sha256="198jqybp0wv9mxmr5iqs4sm922kz37zlf4239hfbw0ziyaz5jg2z"; }
+{ url = "https://github.com/SmarTS-Lab/OpenIPSL.git"; rev = "de811927d6a9854322d3d90ec1d103371042e9c6"; sha256="1w1mjrin5qrq9s31xl36sifx9irni200np6rpi4qd7jq7xfrq2sl"; }
+{ url = "https://github.com/lochel/PNlib.git"; rev = "7a664725a745476d0bf451ede22d90591dbf6fa6"; sha256="0gkkfryqmyjdhsrnjirk8wdm1zsnihsw3g1s4j8blq9a1vh5s7mz"; }
+{ url = "https://github.com/modelica-3rdparty/PVSystems.git"; rev = "12d2090204e397f160d9f885d66c6c279fc8e626"; sha256="044by2yls0rc16nq006f4x8wmnfncv1mrzqpiigflxqpncj0hf62"; }
+{ url = "https://github.com/modelica-3rdparty/PhotoVoltaics.git"; rev = "2a14e123b46e30424bc72489a95489681731baf6"; sha256="1razrzqq7hvr1ii1kcifjg52zzwm14vcnpjy1vbsdilgl77v8x05"; }
+{ url = "https://github.com/MarekMatejak/Physiolibrary.git"; rev = "e3d2828145089dcdd543b332d670259899de80b1"; sha256="0xqnmmjxfqilssbp0kxvkav50181c3xpr25xxfv4jmkxy8qm2wgi"; }
+{ url = "https://github.com/modelica-3rdparty/Physiomodel.git"; rev = "40d8ae7386643db2ffb9f3305f9e00928652f399"; sha256="08f58ihz7fx9y9hbpjgb4fqyqgq4dnygfdrn4a305kaqlf1x8dlp"; }
+{ url = "https://github.com/dzimmer/PlanarMechanics.git"; rev = "0cec8e63cc75168e19e634f22ea445a57e3b117d"; sha256="10bzzsy2jaasxf4mrqgfbi8fnp2gxs4c9wb4gijvj46iwxl913w4"; }
+{ url = "https://github.com/modelica/PowerSystems.git"; rev = "44ecf8d170c5ce80281b306e706058329e706966"; sha256="0kh4ddjwck0h01fmv8b34bk0zg1pm15nd0rhljh9zlh2vsas3s5z"; }
+{ url = "https://github.com/modelica/PowerSystems.git"; rev = "3bdc215576fd325ad6e715a9a5c0318593b69fd1"; sha256="1xwhwich7gi6vl33zl2r78xdjklchgkjcnvww6390j20l1wjznkn"; }
+{ url = "https://github.com/modelica-3rdparty/PraxisSimulationstechnik.git"; rev = "7446be67ec1c931b1d43fb51721b23b495916c1f"; sha256="13sgi6w0cddq9vqc37y10x58m7x0lwx5fgva3dgcvzf892zly47h"; }
+{ url = "https://github.com/modelica-3rdparty/QSSFluidFlow.git"; rev = "d84a2c107132f2cd47ea3c3751238d69e4b1f64b"; sha256="0pxx8phqamr0ck0pvy0qswv19ayqsdjaardjh1z67shl5c9jvhv6"; }
+{ url = "https://github.com/modelica-3rdparty/RealTimeCoordinationLibrary.git"; rev = "5aaf3c3971850ff7ecdb1392b8ef020b605235e8"; sha256="0pqg1c3bnwyj1sc0q32idd0xmdz290dippklqnpd7730dwqjm7kd"; }
+{ url = "https://github.com/casella/ScalableTestSuite.git"; rev = "d21658efc9238d5b19f556601a8a40bce2306944"; sha256="1xkv8gghf1bdndi9d4j9zsdnmny79xhq03n4b8dll812vk1vbx26"; }
+{ url = "https://github.com/modelica-3rdparty/Servomechanisms.git"; rev = "3bf82ba5d3f31b4a0ae05f99ae690037358e153e"; sha256="1swka7d58wkg5pqv59lqgfi7gv6rg5vra4j6r76pn9czx9ddal8w"; }
+{ url = "https://openmodelica.org/git/SiemensPower.git"; rev = "73a3bfc6d2ddd72165bb0f3e7e9df48b643a5ed0"; sha256="1km45c0lyjrnflb84rlid5mb9425p0b7w3r9yjmrvnbgmsp8jlpp"; }
 { url = "https://openmodelica.org/git/SiemensPower.git"; rev = "5ef2e38b64ff481801c0db19d52f0bef21f85f77"; sha256="1llnpl2x1g28gari1rk34hdnnwf7a4fwwxlf7i18d8bl1vsrfaja"; }
-{ url = "https://openmodelica.org/git/SiemensPower.git"; rev = "2bd9e367baaa8d44946897c3c3a32a4050ad2a2a"; sha256="1shm9blpn9m87ci6wwkinpmihr1fik9j0a0pj2nxy0cjrr2jzbn4"; }
-{ url = "https://github.com/modelica-3rdparty/Spot.git"; rev = "2f74417f1681570900a1ed373dcbe4b42634ec7b"; sha256="0k5h2k6x98zvvsafpw7y16xs9d6lxz0csa0mlm4wwggaywadn255"; }
-{ url = "https://github.com/modelica-3rdparty/SystemDynamics.git"; rev = "c58a26dc3e62a50e64fd336dc4aa499b2d5ad314"; sha256="0ra3a2vgqmry92kmm060gfa41mrpkgbs4swzl78ih3icawfzjz8q"; }
-{ url = "https://github.com/modelica-3rdparty/ThermoPower.git"; rev = "e012268625dd1645fe5570cf31d64129d83a8192"; sha256="1rlkli48kc9hnkplgb0bjkb6ajn7agiw4yh9l5sfvlv7k7k2gc8l"; }
+{ url = "https://openmodelica.org/git/SiemensPower.git"; rev = "88e758037da4a8ca1b21b468409b15417a27d992"; sha256="0rzg7k7p6ncfqsh60sl7yzbgkg96wazhcszq2jbnrdh7qwgxsd84"; }
+{ url = "https://github.com/SolarTherm/SolarTherm.git"; rev = "5d59986646b968514da517ebdda96267da8bc737"; sha256="17j762kcddlqj25cgpmwww0a096jd1acajag1l15g4x55s55wqsm"; }
+{ url = "https://github.com/SolarTherm/SolarTherm.git"; rev = "7c1ddcd95378793b10e3727607c53be24f9f94fd"; sha256="01gblk7bhhlw4vmm5hmlbk2x2qag450h95dhn23if3s0kpqkg8z0"; }
+{ url = "https://github.com/modelica-3rdparty/Spot.git"; rev = "b5c084ca0cbb13ba137ac2c449240410cecfaaf1"; sha256="06558pr89i31vp2xijvxy7xcj6zhqbhhci90dr13ivniljighwk7"; }
+{ url = "https://github.com/modelica-3rdparty/SystemDynamics.git"; rev = "b0347610cb57ecec6756e78cb51ab5e94eb7b176"; sha256="0i5582av3zg2p1mi8qpvyg2l3s25nihgv7id2m0w06a30izbrv1f"; }
+{ url = "https://github.com/adrpo/ThermalSeparation.git"; rev = "dfc92e343d139a56ff767d77bbb37b257d784e27"; sha256="01wy2jg5r8pjiqkbqk72ag1mwqj7q5cnh3afiiiwj1qwy6ywpxij"; }
+{ url = "https://github.com/casella/ThermoPower.git"; rev = "66fa9aa2fca229efebf06c0d00c2fcc8db92bb00"; sha256="031m19vrrv23s4wy8azyh7hn5x3zh2akhxay07s0zixnh0bnrhz2"; }
 { url = "https://openmodelica.org/git/ThermoSysPro.git"; rev = "d4f9c3ed35f7520f82439eb6e9f4057ae0f82b73"; sha256="0hxbn26g479qkr6rrglx9ljdxnpzd5ll1sf2v08skghrdjjb8jcx"; }
-{ url = "https://openmodelica.org/git/ThermoSysPro.git"; rev = "51e7ea2d2e121ee640e7897335c294923f8eaeb0"; sha256="0l11mzjkaxndsqrnnr0z7qvk08svv229119qkm81yb53ich9wnyw"; }
-{ url = "https://github.com/modelica/VehicleInterfaces.git"; rev = "ad956a35643d53e207ee126d67ea1f3f38337a39"; sha256="0g90cqwjpi06gn7vca5kqnz56im76s2hrdqjhsj2bl43rza8mhr0"; }
-{ url = "https://github.com/modelica-3rdparty/WasteWater.git"; rev = "90ff44ac791ba5ed98444c8597efbd2a2af01cad"; sha256="1icrn0y389rhxmf6i0mnsfgw9v9j5innpkz3q069rfm2ji268b12"; }
-{ url = "https://github.com/xogeny/XogenyTest.git"; rev = "9b98981e8ff0f440dd319d1a806e1fd2f0ab3436"; sha256="18glaxrlxfml26w7ljlf0yj3ah1fnhpbg01py28nplsgnrfwfwqj"; }
-{ url = "https://github.com/modelica-3rdparty/msgpack-modelica.git"; rev = "6ce2ca600c4902038c0f20b43ed442f1ee204310"; sha256="01x5a9y11yf62sc0j2y49yxwm24imj2lfl3z5mwvi9038gwn0lkx"; }
-{ url = "https://github.com/modelica-3rdparty/netCDF-DataReader.git"; rev = "3d2cc8272abfbc4b667d8868f851bf3e11c6f00e"; sha256="194810a4rn0flxgirrlnxsbxarnm97309dkp1w7nva9zv1q3wj7h"; }
-{ url = "https://github.com/joewa/open-bldc-modelica.git"; rev = "7817cd703b88fc1f433269d32c31e75eb50a21c6"; sha256="1plkxkx51f9yi99ysarmx2ymldizvyr0m66k996y5lj5h81jv8a8"; }
+{ url = "https://openmodelica.org/git/ThermoSysPro.git"; rev = "db81ae1b5a6a85f6c6c7693244cafa6087e18ff5"; sha256="12fsf0xxxc1ja6vmm9ff85f8j5sg1lb7w4g57s2w3fkf4d3a7d0c"; }
+{ url = "https://github.com/lenaRB/VVDRlib.git"; rev = "eae4981674642eddffc7f2aa3690320fcaddee0e"; sha256="0qxxk2xlas5mqyc1h8ndic208qj1sm5mr5y8664kv3py7i8jdqi4"; }
+{ url = "https://github.com/modelica/VehicleInterfaces.git"; rev = "ad956a35643d53e207ee126d67ea1f3f38337a39"; sha256="0dgawpfdl83s03lyhv8i4igczkiz356bg3kw00hvnc84hhfqsgb2"; }
+{ url = "https://github.com/modelica/VehicleInterfaces.git"; rev = "refs/tags/v1.2.4"; sha256="04d07yayhxvs9f03z4kin54wzwqgva2nqzf900r3cvhfzf9h1z5b"; }
+{ url = "https://github.com/modelica-3rdparty/WasteWater.git"; rev = "0c5eecaadf82cd9e3a6a4ffa6241903e38fd1946"; sha256="045kwzk7i8iaind94r5yfs1mfa4n3dh6s2803v3rzplhcxcsgd3d"; }
+{ url = "https://github.com/modelica-3rdparty/Wavelet.git"; rev = "0efd31402f62014dc8f4774e043b45428f390156"; sha256="1wvn2qk5vy7bsxwkmdfkaqz5cvpq188gs8j40sj3yb8hvlba25ip"; }
+{ url = "https://github.com/modelica-3rdparty/WindPowerPlants.git"; rev = "5f97dc877e13fc91773a893827f6bc074a9f5a83"; sha256="1k3rqf7x568xajdbkwdkki5hxinvajd2s1pdq6kpp6x52qkgf8r3"; }
+{ url = "https://github.com/xogeny/XogenyTest.git"; rev = "4410a3224e1803565d57ff323c3bef5a4bfd6b4d"; sha256="1ylf3cij953gsynmqdbsw5sf6vv4cqsiv18gvp07f5xprpf0rb00"; }
+{ url = "https://github.com/modelica-3rdparty/buildsyspro.git"; rev = "232d51c4fe28ce79cc12b58167ebaf98c2b74010"; sha256="08s0bjn11053qhxrb4amh765idy0whsbxwz6g9x7g1vb2imz0bwi"; }
+{ url = "https://github.com/modelica-3rdparty/ipsl.git"; rev = "e0e3ea079a0398a3b0b094baaa3736350faa525b"; sha256="1w2iah8c5d8n01wmxydjk0rrcxh88g8yjy2zmv403azcccq7byzp"; }
+{ url = "https://github.com/modelica-3rdparty/modelica-flight.git"; rev = "f3ae1c3ebe1b33921654a0e0d59d6e65f0bcfe84"; sha256="028qwk80lhspacxzgyn4mb3zqp9lhqgmmjbnz4y9x7h0dwxpa470"; }
+{ url = "https://github.com/modelica-3rdparty/msgpack-modelica.git"; rev = "594179d1625947e7da82e6f92a7cb61c6bb9859f"; sha256=""; }
+{ url = "https://github.com/modelica-3rdparty/netCDF-DataReader.git"; rev = "d08cc3471e85b4f50b04e2e41b1886825af83eaf"; sha256="1fnay1wy1cwmvaakxaqgsvgm6wq3phdijpmvkrs5icghgwjykc8w"; }
+{ url = "https://github.com/joewa/open-bldc-modelica.git"; rev = "58a83b5b36f267613de4676c95163489b1ddc2e7"; sha256="0wf6dn64d2psv9b3xg5227vzpk109r3dqzi4m2wwhrilaxs3v004"; }
+{ url = "https://github.com/modelica-3rdparty/openfdm.git"; rev = "382562b4b3a499472017977e52e62b6ac2f88baa"; sha256="1yzj9471fls0i3aij8clbsvw8nq6v4412bcl44xj51ai1qdzq4mh"; }
 ]
diff --git a/pkgs/applications/science/misc/openmodelica/src-libs-svn.nix b/pkgs/applications/science/misc/openmodelica/src-libs-svn.nix
index 244da64fb4e6..9d28f7e1d17f 100644
--- a/pkgs/applications/science/misc/openmodelica/src-libs-svn.nix
+++ b/pkgs/applications/science/misc/openmodelica/src-libs-svn.nix
@@ -1,5 +1,5 @@
 [
 { url = "https://svn.modelica.org/projects/Modelica_ElectricalSystems/InstantaneousSymmetricalComponents"; rev = "7978"; sha256="0f100c7bz4ai3ryhpkbbszw8z6mykvg40p03ic92n2qq58wjk37z"; }
-{ url = "https://svn.modelica.org/projects/Modelica_EmbeddedSystems/trunk/Modelica_StateGraph2"; rev = "8121"; sha256="1cys57nc1yzkr5admc139qs5pa48rj3g69pb3j3s9xcmpd483hzp"; }
+{ url = "https://svn.modelica.org/projects/Modelica_EmbeddedSystems/trunk/Modelica_StateGraph2"; rev = "9594"; sha256="0cqx07vasxay4q0c4dff8kvpy3acynznsfyxxdq9a5lhq391x634"; }
 { url = "https://svn.modelica.org/projects/Modelica_ElectricalSystems/Modelica_PowerFlow/trunk"; rev = "3174"; sha256="0yviw1b8psn8vfyl4q1naylak3lcqi2q1bqplqg3gg9iw4aiymxl"; }
 ]
diff --git a/pkgs/applications/science/misc/openmodelica/src-main.nix b/pkgs/applications/science/misc/openmodelica/src-main.nix
index 99e82259bfe6..9046533857e5 100644
--- a/pkgs/applications/science/misc/openmodelica/src-main.nix
+++ b/pkgs/applications/science/misc/openmodelica/src-main.nix
@@ -1,6 +1,6 @@
 {
-  url = "https://openmodelica.org/git-readonly/OpenModelica.git";
+  url = "https://github.com/OpenModelica/OpenModelica.git";
   fetchSubmodules = true;
-  rev = "8c5d48eb31a638d5220621b20377bfe6f9e9535e";
-  sha256 = "0i5cznkh4wwayjqms14f3phizqm493nrr1yjgs9747nfw7vnwsff";
+  rev = "v1.13.0";
+  sha256 = "00vbhvqm79pndx03g1azdsv12yraxnwa5j4sqy5w35bm448ahzjp";
 }
diff --git a/pkgs/applications/science/misc/openmodelica/update-src-libs-git.sh b/pkgs/applications/science/misc/openmodelica/update-src-libs-git.sh
index 481a89796415..894bff4903b5 100755
--- a/pkgs/applications/science/misc/openmodelica/update-src-libs-git.sh
+++ b/pkgs/applications/science/misc/openmodelica/update-src-libs-git.sh
@@ -30,7 +30,7 @@ fetchgit {
   sha256 = "0000000000000000000000000000000000000000000000000000";
 }
 EOF
-SHA=`nix-build check.nix 2>&1 | sed -n 's/.*instead has ‘\(.*\)’.*/\1/g p'`
+SHA=`nix-build check.nix 2>&1 | sed -n "s/.* '\(.*\)' instead of the expected hash .*/\1/g p"`
 echo "{ url = $1; rev = $T; sha256=\"$SHA\"; }"
 else
 cat >check.nix <<EOF
@@ -41,7 +41,7 @@ fetchgit {
   sha256 = "0000000000000000000000000000000000000000000000000000";
 }
 EOF
-SHA=`nix-build check.nix 2>&1 | sed -n 's/.*instead has ‘\(.*\)’.*/\1/g p'`
+SHA=`nix-build check.nix 2>&1 | sed -n "s/.* '\(.*\)' instead of the expected hash .*/\1/g p"`
 echo "{ url = $1; rev = $2; sha256=\"$SHA\"; }"
 fi
 
@@ -61,4 +61,3 @@ while read NM TGT URL BR REV ; do
 done
 
 echo ']' >> $OUT
-
diff --git a/pkgs/applications/science/misc/openmodelica/update-src-libs-svn.sh b/pkgs/applications/science/misc/openmodelica/update-src-libs-svn.sh
index 972bc7d61f13..76834df6b7a9 100755
--- a/pkgs/applications/science/misc/openmodelica/update-src-libs-svn.sh
+++ b/pkgs/applications/science/misc/openmodelica/update-src-libs-svn.sh
@@ -28,7 +28,7 @@ fetchsvn {
   sha256 = "0000000000000000000000000000000000000000000000000000";
 }
 EOF
-SHA=`nix-build check.nix 2>&1 | sed -n 's/.*instead has ‘\(.*\)’.*/\1/g p'`
+SHA=`nix-build check.nix 2>&1 | sed -n "s/.* '\(.*\)' instead of the expected hash .*/\1/g p"`
 echo "{ url = $1; rev = $2; sha256=\"$SHA\"; }"
 
 # nix-build check.nix
@@ -47,4 +47,3 @@ while read NM TGT URL REV ; do
 done
 
 echo ']' >> $OUT
-
