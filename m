From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm8 19.1.1 fails to bulid since mercurial update in 88a473fc12e24ba850ae4b120ae0c766d9dd6840
Date: Thu, 26 Dec 2019 06:39:24 +0000
Message-ID: <76527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76527
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

graalvm8 fails to build on NixOS since 88a473fc12e24ba850ae4b120ae0c766d9dd6840 (found by git bisect).

This commit removes `hg-git` from `propagatedBuildInputs` for mercurial.  Adding it back errors out with `hg-git-0.8.12 not supported for interpreter python3.7`.  (I'm not sure if this is the issue, but it seems most likely?)

**To Reproduce**
```
nix-build . -A graalvm8
```
**Expected behavior**
Build succeeds

**Screenshots**
```
these derivations will be built:
  /nix/store/2bxk4xmzik3qx0aw6457wx3054kj2jxc-graal-19.1.1.drv
building '/nix/store/2bxk4xmzik3qx0aw6457wx3054kj2jxc-graal-19.1.1.drv'...
unpacking sources
unpacking source archive /nix/store/mmxxlrhaa4bxfsyi16b6vi7ff9wx59m8-source
source root is source
adding .gitattributes
adding .gitignore
adding .travis.yml
 <<...snip...>>>
adding truffleruby/tool/update_copyright.rb
adding truffleruby/utils.libsonnet
adding truffleruby/versions.json
warning: filename contains ':', which is reserved on Windows: 'truffleruby/spec/truffle/methods/Enumerator::Lazy.txt'
no username found, using 'nixbld@localhost' instead
no username found, using 'nixbld@localhost' instead
0 files updated, 0 files merged, 1 files removed, 0 files unresolved
WARNING: LOOKING FOR: /nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/mx.mx
WARNING: LOOKING FOR: /build/source/vm/mx.vm
WARNING: FAKE CLONE: truffle
WARNING: LOOKING FOR: /build/source/truffle/mx.truffle
WARNING: FAKE CLONE: graal-nodejs
WARNING: LOOKING FOR: /build/mxgitcache/graaljs/graal-nodejs/mx.graal-nodejs
WARNING: FAKE CLONE: graalpython
WARNING: LOOKING FOR: /build/mxgitcache/graalpython/mx.graalpython
WARNING: FAKE CLONE: sdk
WARNING: LOOKING FOR: /build/source/sdk/mx.sdk
WARNING: FAKE CLONE: graal-js
WARNING: LOOKING FOR: /build/mxgitcache/graaljs/graal-js/mx.graal-js
WARNING: FAKE CLONE: sulong
WARNING: LOOKING FOR: /build/source/sulong/mx.sulong
WARNING: FAKE CLONE: regex
WARNING: LOOKING FOR: /build/source/regex/mx.regex
WARNING: FAKE CLONE: substratevm
WARNING: LOOKING FOR: /build/source/substratevm/mx.substratevm
WARNING: FAKE CLONE: tools
WARNING: LOOKING FOR: /build/source/tools/mx.tools
WARNING: FAKE CLONE: compiler
WARNING: LOOKING FOR: /build/source/compiler/mx.compiler
No dist name for ['cmp', 'gu', 'gvm', 'ins', 'js', 'libpoly', 'nfi', 'ni', 'nil', 'njs', 'nju', 'poly', 'polynative', 'pro', 'pyn', 'pynl', 'rgx', 'slg', 'stage1', 'svm', 'svml', 'tfl', 'vvm']
No dist name for ['cmp', 'gu', 'gvm', 'ins', 'js', 'libpoly', 'nfi', 'ni', 'nil', 'njs', 'nju', 'poly', 'polynative', 'pro', 'pyn', 'pynl', 'rgx', 'slg', 'svm', 'svml', 'tfl', 'vvm']
Adding Truffle (GraalVMSvmMacro) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Component installer (GraalVmJdkComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding SubstrateVM (GraalVmJreComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding GraalVM Chrome Inspector (GraalVmTool) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Native Image JUnit (GraalVMSvmMacro) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Native Image licence files (GraalVmJreComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Native Image (GraalVmJreComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding TRegex (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Polyglot.Native (GraalVmJreComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding GraalVM Profiler (GraalVmTool) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding GraalVM license files (GraalVmComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Truffle NFI (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Graal.js (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Graal.nodejs (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding SubstrateVM LLVM (GraalVmJreComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding VisualVM (GraalVmJdkComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Graal.Python (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Graal.Python license files (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding Sulong (GraalVmLanguage) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
Adding GraalVM compiler (GraalVmJvmciComponent) to the GRAALVM_UNKNOWN GraalVmLayoutDistribution
'GRAALVM_UNKNOWN' has layout:
{'<jdk_base>/': ['file:GRAALVM-README.md',
                 'link:jre/lib/svm/LICENSE_NATIVEIMAGE.txt',
                 'link:jre/languages/python/LICENSE_GRAALPYTHON.txt',
                 'link:jre/languages/python/3rd_party_licenses_graalpython.txt'],
 '<jdk_base>/./': ['extracted-dependency:vm:VM_GRAALVM_SUPPORT'],
 '<jdk_base>/bin/': ['link:../jre/bin/polyglot',
                     'link:../lib/installer/bin/gu',
                     'link:../jre/bin/native-image-configure',
                     'link:../jre/bin/native-image',
                     'link:../jre/bin/rebuild-images',
                     'link:../jre/bin/js',
                     'link:../jre/bin/node',
                     'link:../jre/bin/npm',
                     'extracted-dependency:tools:VISUALVM_PLATFORM_SPECIFIC/./bin/<exe:jvisualvm>',
                     'link:../jre/bin/graalpython',
                     'link:../jre/bin/lli'],
 '<jdk_base>/include/': ['extracted-dependency:truffle:TRUFFLE_NFI_NATIVE/include/*'],
 '<jdk_base>/lib/installer/': ['dependency:vm:INSTALLER',
                               {'_str_': 'dependency:vm:INSTALLER/*.src.zip',
                                'dependency': 'vm:INSTALLER',
                                'if_stripped': 'exclude',
                                'optional': True,
                                'path': '*.src.zip',
                                'source_type': 'dependency'},
                               'extracted-dependency:vm:INSTALLER_GRAALVM_SUPPORT'],
 '<jdk_base>/lib/visualvm/': ['extracted-dependency:tools:VISUALVM_GRAALVM_SUPPORT'],
 '<jdk_base>/release': ['string:OS_NAME=linux\nOS_ARCH=amd64\nSOURCE="compiler:134549ccf4d3130f88b52b3f5738934845fedce7 graal-js:134549ccf4d3130f88b52b3f5738934845fedce7 graal-nodejs:134549ccf4d3130f88b52b3f5738934845fedce7 graalpython:134549ccf4d3130f88b52b3f5738934845fedce7 regex:134549ccf4d3130f88b52b3f5738934845fedce7 sdk:134549ccf4d3130f88b52b3f5738934845fedce7 substratevm:134549ccf4d3130f88b52b3f5738934845fedce7 sulong:134549ccf4d3130f88b52b3f5738934845fedce7 tools:134549ccf4d3130f88b52b3f5738934845fedce7 truffle:134549ccf4d3130f88b52b3f5738934845fedce7 vm:134549ccf4d3130f88b52b3f5738934845fedce7"\nCOMMIT_INFO={"compiler": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "graal-js": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "graal-nodejs": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "graalpython": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "regex": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "sdk": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "substratevm": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "sulong": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "tools": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "truffle": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "vm": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}}\nGRAALVM_VERSION=19.1.1'],
 '<jre_base>/bin/': ['link:../lib/svm/bin/native-image-configure',
                     'link:../lib/svm/bin/native-image',
                     'link:../lib/svm/bin/rebuild-images',
                     'link:../languages/js/bin/js',
                     'link:../languages/js/bin/node',
                     'link:../languages/js/bin/npm',
                     'link:../languages/python/bin/graalpython',
                     'link:../languages/llvm/bin/lli'],
 '<jre_base>/bin/<exe:polyglot>': ['dependency:polyglot.image'],
 '<jre_base>/languages/js/': ['dependency:graal-js:GRAALJS',
                              'dependency:graal-js:ICU4J',
                              'dependency:graal-js:ASM-6.2.1',
                              'dependency:graal-js:ASM_TREE-6.2.1',
                              'dependency:graal-js:ASM_ANALYSIS-6.2.1',
                              'dependency:graal-js:ASM_COMMONS-6.2.1',
                              'dependency:graal-js:ASM_UTIL-6.2.1',
                              {'_str_': 'dependency:graal-js:GRAALJS/*.src.zip',
                               'dependency': 'graal-js:GRAALJS',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ICU4J/*.src.zip',
                               'dependency': 'graal-js:ICU4J',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_TREE-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_TREE-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_ANALYSIS-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_ANALYSIS-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_COMMONS-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_COMMONS-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_UTIL-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_UTIL-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              'extracted-dependency:graal-js:GRAALJS_GRAALVM_SUPPORT',
                              'extracted-dependency:graal-js:ICU4J-DIST',
                              'dependency:graal-nodejs:TRUFFLENODE',
                              {'_str_': 'dependency:graal-nodejs:TRUFFLENODE/*.src.zip',
                               'dependency': 'graal-nodejs:TRUFFLENODE',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              'extracted-dependency:graal-nodejs:TRUFFLENODE_GRAALVM_SUPPORT'],
 '<jre_base>/languages/js/bin/js': ['dependency:js.image'],
 '<jre_base>/languages/llvm/': ['dependency:sulong:SULONG',
                                {'_str_': 'dependency:sulong:SULONG/*.src.zip',
                                 'dependency': 'sulong:SULONG',
                                 'if_stripped': 'exclude',
                                 'optional': True,
                                 'path': '*.src.zip',
                                 'source_type': 'dependency'},
                                'extracted-dependency:sulong:SULONG_HOME',
                                'extracted-dependency:sulong:SULONG_GRAALVM_DOCS'],
 '<jre_base>/languages/llvm/bin/lli': ['dependency:lli.image'],
 '<jre_base>/languages/nfi/': ['dependency:truffle:TRUFFLE_NFI',
                               {'_str_': 'dependency:truffle:TRUFFLE_NFI/*.src.zip',
                                'dependency': 'truffle:TRUFFLE_NFI',
                                'if_stripped': 'exclude',
                                'optional': True,
                                'path': '*.src.zip',
                                'source_type': 'dependency'},
                               'extracted-dependency:truffle:TRUFFLE_NFI_GRAALVM_SUPPORT'],
 '<jre_base>/languages/python/': ['dependency:graalpython:GRAALPYTHON',
                                  {'_str_': 'dependency:graalpython:GRAALPYTHON/*.src.zip',
                                   'dependency': 'graalpython:GRAALPYTHON',
                                   'if_stripped': 'exclude',
                                   'optional': True,
                                   'path': '*.src.zip',
                                   'source_type': 'dependency'},
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_SUPPORT',
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_DOCS',
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_LICENSES'],
 '<jre_base>/languages/python/bin/graalpython': ['dependency:graalpython.image'],
 '<jre_base>/languages/regex/': ['dependency:regex:TREGEX',
                                 {'_str_': 'dependency:regex:TREGEX/*.src.zip',
                                  'dependency': 'regex:TREGEX',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 'extracted-dependency:regex:TREGEX_GRAALVM_SUPPORT'],
 '<jre_base>/lib//svm/macros/junit/': ['extracted-dependency:substratevm:NATIVE_IMAGE_JUNIT_SUPPORT'],
 '<jre_base>/lib//svm/macros/junit/builder/': ['dependency:mx:JUNIT_TOOL',
                                               'dependency:mx:JUNIT',
                                               'dependency:mx:HAMCREST',
                                               {'_str_': 'dependency:mx:JUNIT_TOOL/*.src.zip',
                                                'dependency': 'mx:JUNIT_TOOL',
                                                'if_stripped': 'exclude',
                                                'optional': True,
                                                'path': '*.src.zip',
                                                'source_type': 'dependency'},
                                               {'_str_': 'dependency:mx:JUNIT/*.src.zip',
                                                'dependency': 'mx:JUNIT',
                                                'if_stripped': 'exclude',
                                                'optional': True,
                                                'path': '*.src.zip',
                                                'source_type': 'dependency'},
                                               {'_str_': 'dependency:mx:HAMCREST/*.src.zip',
                                                'dependency': 'mx:HAMCREST',
                                                'if_stripped': 'exclude',
                                                'optional': True,
                                                'path': '*.src.zip',
                                                'source_type': 'dependency'}],
 '<jre_base>/lib//svm/macros/truffle/': ['extracted-dependency:truffle:TRUFFLE_GRAALVM_SUPPORT'],
 '<jre_base>/lib/<arch>/': ['extracted-dependency:truffle:TRUFFLE_NFI_NATIVE/bin/<lib:trufflenfi>'],
 '<jre_base>/lib/<arch>/server/vm.properties': ['string:name=OpenJDK 64-Bit GraalVM 19.1.1'],
 '<jre_base>/lib/amd64/libnative-image-agent.so': ['dependency:libnative-image-agent.so.image'],
 '<jre_base>/lib/boot/': ['dependency:sdk:GRAAL_SDK',
                          'dependency:sdk:GRAAL_SDK/*.src.zip',
                          'dependency:graal-js:GRAALJS_SCRIPTENGINE',
                          {'_str_': 'dependency:graal-js:GRAALJS_SCRIPTENGINE/*.src.zip',
                           'dependency': 'graal-js:GRAALJS_SCRIPTENGINE',
                           'if_stripped': 'exclude',
                           'optional': True,
                           'path': '*.src.zip',
                           'source_type': 'dependency'}],
 '<jre_base>/lib/graal/': ['dependency:compiler:GRAAL_PROCESSOR_COMMON',
                           'dependency:compiler:GRAAL_OPTIONS_PROCESSOR',
                           'dependency:compiler:GRAAL_SERVICEPROVIDER_PROCESSOR',
                           'dependency:compiler:GRAAL_NODEINFO_PROCESSOR',
                           'dependency:compiler:GRAAL_REPLACEMENTS_PROCESSOR',
                           'dependency:compiler:GRAAL_COMPILER_MATCH_PROCESSOR',
                           {'_str_': 'dependency:compiler:GRAAL_PROCESSOR_COMMON/*.src.zip',
                            'dependency': 'compiler:GRAAL_PROCESSOR_COMMON',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_OPTIONS_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_OPTIONS_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_SERVICEPROVIDER_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_SERVICEPROVIDER_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_NODEINFO_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_NODEINFO_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_REPLACEMENTS_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_REPLACEMENTS_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_COMPILER_MATCH_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_COMPILER_MATCH_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'}],
 '<jre_base>/lib/graalvm/': ['dependency:sdk:LAUNCHER_COMMON',
                             'dependency:sdk:LAUNCHER_COMMON/*.src.zip',
                             'dependency:substratevm:SVM_CONFIGURE',
                             {'_str_': 'dependency:substratevm:SVM_CONFIGURE/*.src.zip',
                              'dependency': 'substratevm:SVM_CONFIGURE',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:substratevm:SVM_DRIVER',
                             {'_str_': 'dependency:substratevm:SVM_DRIVER/*.src.zip',
                              'dependency': 'substratevm:SVM_DRIVER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:substratevm:SVM_AGENT',
                             {'_str_': 'dependency:substratevm:SVM_AGENT/*.src.zip',
                              'dependency': 'substratevm:SVM_AGENT',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:graal-js:GRAALJS_LAUNCHER',
                             {'_str_': 'dependency:graal-js:GRAALJS_LAUNCHER/*.src.zip',
                              'dependency': 'graal-js:GRAALJS_LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:graalpython:GRAALPYTHON-LAUNCHER',
                             {'_str_': 'dependency:graalpython:GRAALPYTHON-LAUNCHER/*.src.zip',
                              'dependency': 'graalpython:GRAALPYTHON-LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:sulong:SULONG_LAUNCHER',
                             {'_str_': 'dependency:sulong:SULONG_LAUNCHER/*.src.zip',
                              'dependency': 'sulong:SULONG_LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'}],
 '<jre_base>/lib/jvmci/': ['dependency:compiler:GRAAL',
                           'dependency:compiler:GRAAL_MANAGEMENT',
                           {'_str_': 'dependency:compiler:GRAAL/*.src.zip',
                            'dependency': 'compiler:GRAAL',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_MANAGEMENT/*.src.zip',
                            'dependency': 'compiler:GRAAL_MANAGEMENT',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'}],
 '<jre_base>/lib/jvmci/compiler-name': ['string:graal'],
 '<jre_base>/lib/jvmci/parentClassLoader.classpath': ['string:../truffle/truffle-api.jar:../truffle/locator.jar'],
 '<jre_base>/lib/polyglot/': ['dependency:libpolyglot.so.image/*.h',
                              'dependency:substratevm:POLYGLOT_NATIVE_API',
                              {'_str_': 'dependency:substratevm:POLYGLOT_NATIVE_API/*.src.zip',
                               'dependency': 'substratevm:POLYGLOT_NATIVE_API',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              'extracted-dependency:substratevm:POLYGLOT_NATIVE_API_HEADERS'],
 '<jre_base>/lib/polyglot/libpolyglot.so': ['dependency:libpolyglot.so.image'],
 '<jre_base>/lib/svm/': ['dependency:substratevm:LIBRARY_SUPPORT',
                         {'_str_': 'dependency:substratevm:LIBRARY_SUPPORT/*.src.zip',
                          'dependency': 'substratevm:LIBRARY_SUPPORT',
                          'if_stripped': 'exclude',
                          'optional': True,
                          'path': '*.src.zip',
                          'source_type': 'dependency'},
                         'extracted-dependency:substratevm:SVM_GRAALVM_SUPPORT',
                         'extracted-dependency:substratevm:NATIVE_IMAGE_LICENSE_GRAALVM_SUPPORT',
                         'extracted-dependency:substratevm:NATIVE_IMAGE_GRAALVM_SUPPORT'],
 '<jre_base>/lib/svm/bin/native-image': ['dependency:native-image.image'],
 '<jre_base>/lib/svm/bin/native-image-configure': ['dependency:native-image-configure.image'],
 '<jre_base>/lib/svm/builder/': ['dependency:substratevm:SVM',
                                 'dependency:substratevm:OBJECTFILE',
                                 'dependency:substratevm:POINTSTO',
                                 {'_str_': 'dependency:substratevm:SVM/*.src.zip',
                                  'dependency': 'substratevm:SVM',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:substratevm:OBJECTFILE/*.src.zip',
                                  'dependency': 'substratevm:OBJECTFILE',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:substratevm:POINTSTO/*.src.zip',
                                  'dependency': 'substratevm:POINTSTO',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 'dependency:substratevm:SVM_LLVM',
                                 'dependency:compiler:GRAAL_LLVM',
                                 'dependency:compiler:LLVM_WRAPPER',
                                 'dependency:compiler:JAVACPP',
                                 'dependency:compiler:LLVM_PLATFORM_SPECIFIC',
                                 {'_str_': 'dependency:substratevm:SVM_LLVM/*.src.zip',
                                  'dependency': 'substratevm:SVM_LLVM',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:GRAAL_LLVM/*.src.zip',
                                  'dependency': 'compiler:GRAAL_LLVM',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:LLVM_WRAPPER/*.src.zip',
                                  'dependency': 'compiler:LLVM_WRAPPER',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:JAVACPP/*.src.zip',
                                  'dependency': 'compiler:JAVACPP',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:LLVM_PLATFORM_SPECIFIC/*.src.zip',
                                  'dependency': 'compiler:LLVM_PLATFORM_SPECIFIC',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'}],
 '<jre_base>/lib/svm/macros/graalpython-launcher/': ['dependency:graalpython-launcher_native-image.properties',
                                                     'dependency:graalpython-launcher_native-image.properties/polyglot.config'],
 '<jre_base>/lib/svm/macros/js-launcher/': ['dependency:js-launcher_native-image.properties',
                                            'dependency:js-launcher_native-image.properties/polyglot.config'],
 '<jre_base>/lib/svm/macros/lli-launcher/': ['dependency:lli-launcher_native-image.properties',
                                             'dependency:lli-launcher_native-image.properties/polyglot.config'],
 '<jre_base>/lib/svm/macros/native-image-agent-library/': ['dependency:native-image-agent-library_native-image.properties'],
 '<jre_base>/lib/svm/macros/native-image-configure-launcher/': ['dependency:native-image-configure-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/native-image-launcher/': ['dependency:native-image-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/polyglot-launcher/': ['dependency:polyglot-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/polyglot-library/': ['dependency:polyglot-library_native-image.properties'],
 '<jre_base>/lib/truffle/': ['dependency:truffle:TRUFFLE_API',
                             'dependency:truffle:TRUFFLE_API/*.src.zip',
                             'dependency:truffle:TRUFFLE_DSL_PROCESSOR',
                             'dependency:truffle:TRUFFLE_DSL_PROCESSOR/*.src.zip',
                             'dependency:truffle:TRUFFLE_TCK',
                             'dependency:truffle:TRUFFLE_TCK/*.src.zip',
                             'dependency:LOCATOR',
                             'dependency:LOCATOR/*.src.zip'],
 '<jre_base>/tools/chromeinspector/': ['dependency:tools:CHROMEINSPECTOR',
                                       {'_str_': 'dependency:tools:CHROMEINSPECTOR/*.src.zip',
                                        'dependency': 'tools:CHROMEINSPECTOR',
                                        'if_stripped': 'exclude',
                                        'optional': True,
                                        'path': '*.src.zip',
                                        'source_type': 'dependency'},
                                       'extracted-dependency:tools:CHROMEINSPECTOR_GRAALVM_SUPPORT'],
 '<jre_base>/tools/profiler/': ['dependency:tools:TRUFFLE_PROFILER',
                                {'_str_': 'dependency:tools:TRUFFLE_PROFILER/*.src.zip',
                                 'dependency': 'tools:TRUFFLE_PROFILER',
                                 'if_stripped': 'exclude',
                                 'optional': True,
                                 'path': '*.src.zip',
                                 'source_type': 'dependency'},
                                'extracted-dependency:tools:TRUFFLE_PROFILER_GRAALVM_SUPPORT'],
 'graalvm-unknown-19.1.1': [{'_str_': 'file:/build/jvmci8',
                             'exclude': ['/build/jvmci8/COPYRIGHT',
                                         '/build/jvmci8/LICENSE',
                                         '/build/jvmci8/release',
                                         '/build/jvmci8/bin/jvisualvm',
                                         '/build/jvmci8/bin/jvisualvm.exe',
                                         '/build/jvmci8/lib/visualvm',
                                         '/build/jvmci8/jre/lib/amd64/hsdis-amd64.so'],
                             'path': '/build/jvmci8',
                             'source_type': 'file'}]}
Adding TRegex (GraalVmLanguage) to the REGEX_INSTALLABLE GraalVmInstallableComponent
'REGEX_INSTALLABLE' has layout:
{'<jre_base>/languages/regex/': ['dependency:regex:TREGEX',
                                 {'_str_': 'dependency:regex:TREGEX/*.src.zip',
                                  'dependency': 'regex:TREGEX',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 'extracted-dependency:regex:TREGEX_GRAALVM_SUPPORT'],
 '<jre_base>/languages/regex/release': ['string:OS_NAME=linux\nOS_ARCH=amd64\nSOURCE="regex:134549ccf4d3130f88b52b3f5738934845fedce7"\nCOMMIT_INFO={"regex": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}}\nGRAALVM_VERSION=19.1.1']}
Adding Native Image (GraalVmJreComponent) to the NATIVE_IMAGE_INSTALLABLE_SVM GraalVmInstallableComponent
Adding Native Image licence files (GraalVmJreComponent) to the NATIVE_IMAGE_INSTALLABLE_SVM GraalVmInstallableComponent
'NATIVE_IMAGE_INSTALLABLE_SVM' has layout:
{'<jdk_base>/': ['link:jre/lib/svm/LICENSE_NATIVEIMAGE.txt'],
 '<jdk_base>/bin/': ['link:../jre/bin/native-image-configure',
                     'link:../jre/bin/native-image',
                     'link:../jre/bin/rebuild-images'],
 '<jre_base>/bin/': ['link:../lib/svm/bin/native-image-configure',
                     'link:../lib/svm/bin/native-image',
                     'link:../lib/svm/bin/rebuild-images'],
 '<jre_base>/lib/amd64/libnative-image-agent.so': ['dependency:libnative-image-agent.so.image'],
 '<jre_base>/lib/graalvm/': ['dependency:substratevm:SVM_CONFIGURE',
                             {'_str_': 'dependency:substratevm:SVM_CONFIGURE/*.src.zip',
                              'dependency': 'substratevm:SVM_CONFIGURE',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:substratevm:SVM_DRIVER',
                             {'_str_': 'dependency:substratevm:SVM_DRIVER/*.src.zip',
                              'dependency': 'substratevm:SVM_DRIVER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:substratevm:SVM_AGENT',
                             {'_str_': 'dependency:substratevm:SVM_AGENT/*.src.zip',
                              'dependency': 'substratevm:SVM_AGENT',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'}],
 '<jre_base>/lib/svm/': ['extracted-dependency:substratevm:NATIVE_IMAGE_GRAALVM_SUPPORT',
                         'extracted-dependency:substratevm:NATIVE_IMAGE_LICENSE_GRAALVM_SUPPORT'],
 '<jre_base>/lib/svm/bin/native-image': ['dependency:native-image.image'],
 '<jre_base>/lib/svm/bin/native-image-configure': ['dependency:native-image-configure.image'],
 '<jre_base>/lib/svm/macros/native-image-agent-library/': ['dependency:native-image-agent-library_native-image.properties'],
 '<jre_base>/lib/svm/macros/native-image-configure-launcher/': ['dependency:native-image-configure-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/native-image-launcher/': ['dependency:native-image-launcher_native-image.properties']}
Adding Sulong (GraalVmLanguage) to the LLVM_INSTALLABLE_SVM GraalVmInstallableComponent
'LLVM_INSTALLABLE_SVM' has layout:
{'<jdk_base>/bin/': ['link:../jre/bin/lli'],
 '<jre_base>/bin/': ['link:../languages/llvm/bin/lli'],
 '<jre_base>/languages/llvm/': ['dependency:sulong:SULONG',
                                {'_str_': 'dependency:sulong:SULONG/*.src.zip',
                                 'dependency': 'sulong:SULONG',
                                 'if_stripped': 'exclude',
                                 'optional': True,
                                 'path': '*.src.zip',
                                 'source_type': 'dependency'},
                                'extracted-dependency:sulong:SULONG_HOME',
                                'extracted-dependency:sulong:SULONG_GRAALVM_DOCS'],
 '<jre_base>/languages/llvm/bin/lli': ['dependency:lli.image'],
 '<jre_base>/languages/llvm/release': ['string:OS_NAME=linux\nOS_ARCH=amd64\nSOURCE="sulong:134549ccf4d3130f88b52b3f5738934845fedce7"\nCOMMIT_INFO={"sulong": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}}\nGRAALVM_VERSION=19.1.1'],
 '<jre_base>/lib/graalvm/': ['dependency:sulong:SULONG_LAUNCHER',
                             {'_str_': 'dependency:sulong:SULONG_LAUNCHER/*.src.zip',
                              'dependency': 'sulong:SULONG_LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'}],
 '<jre_base>/lib/svm/macros/lli-launcher/': ['dependency:lli-launcher_native-image.properties',
                                             'dependency:lli-launcher_native-image.properties/polyglot.config']}
Adding Truffle NFI (GraalVmLanguage) to the NFI_INSTALLABLE GraalVmInstallableComponent
'NFI_INSTALLABLE' has layout:
{'<jre_base>/languages/nfi/': ['dependency:truffle:TRUFFLE_NFI',
                               {'_str_': 'dependency:truffle:TRUFFLE_NFI/*.src.zip',
                                'dependency': 'truffle:TRUFFLE_NFI',
                                'if_stripped': 'exclude',
                                'optional': True,
                                'path': '*.src.zip',
                                'source_type': 'dependency'},
                               'extracted-dependency:truffle:TRUFFLE_NFI_GRAALVM_SUPPORT'],
 '<jre_base>/languages/nfi/release': ['string:OS_NAME=linux\nOS_ARCH=amd64\nSOURCE="truffle:134549ccf4d3130f88b52b3f5738934845fedce7"\nCOMMIT_INFO={"truffle": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}}\nGRAALVM_VERSION=19.1.1']}
Adding Graal.Python (GraalVmLanguage) to the PYTHON_INSTALLABLE_SVM GraalVmInstallableComponent
Adding Graal.Python license files (GraalVmLanguage) to the PYTHON_INSTALLABLE_SVM GraalVmInstallableComponent
'PYTHON_INSTALLABLE_SVM' has layout:
{'<jdk_base>/': ['link:jre/languages/python/LICENSE_GRAALPYTHON.txt',
                 'link:jre/languages/python/3rd_party_licenses_graalpython.txt'],
 '<jdk_base>/bin/': ['link:../jre/bin/graalpython'],
 '<jre_base>/bin/': ['link:../languages/python/bin/graalpython'],
 '<jre_base>/languages/python/': ['dependency:graalpython:GRAALPYTHON',
                                  {'_str_': 'dependency:graalpython:GRAALPYTHON/*.src.zip',
                                   'dependency': 'graalpython:GRAALPYTHON',
                                   'if_stripped': 'exclude',
                                   'optional': True,
                                   'path': '*.src.zip',
                                   'source_type': 'dependency'},
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_SUPPORT',
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_DOCS',
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_LICENSES'],
 '<jre_base>/languages/python/bin/graalpython': ['dependency:graalpython.image'],
 '<jre_base>/languages/python/release': ['string:OS_NAME=linux\nOS_ARCH=amd64\nSOURCE="graalpython:134549ccf4d3130f88b52b3f5738934845fedce7 graalpython:134549ccf4d3130f88b52b3f5738934845fedce7"\nCOMMIT_INFO={"graalpython": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}}\nGRAALVM_VERSION=19.1.1'],
 '<jre_base>/lib/graalvm/': ['dependency:graalpython:GRAALPYTHON-LAUNCHER',
                             {'_str_': 'dependency:graalpython:GRAALPYTHON-LAUNCHER/*.src.zip',
                              'dependency': 'graalpython:GRAALPYTHON-LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'}],
 '<jre_base>/lib/svm/macros/graalpython-launcher/': ['dependency:graalpython-launcher_native-image.properties',
                                                     'dependency:graalpython-launcher_native-image.properties/polyglot.config']}
Adding Truffle (GraalVMSvmMacro) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Component installer (GraalVmJdkComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding SubstrateVM (GraalVmJreComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding GraalVM Chrome Inspector (GraalVmTool) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Native Image JUnit (GraalVMSvmMacro) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Native Image licence files (GraalVmJreComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Native Image (GraalVmJreComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding TRegex (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Polyglot.Native (GraalVmJreComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding GraalVM Profiler (GraalVmTool) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding GraalVM license files (GraalVmComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Truffle NFI (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Graal.js (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Graal.nodejs (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding SubstrateVM LLVM (GraalVmJreComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding VisualVM (GraalVmJdkComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Graal.Python (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Graal.Python license files (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding Sulong (GraalVmLanguage) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
Adding GraalVM compiler (GraalVmJvmciComponent) to the GRAALVM_UNKNOWN_STAGE1 GraalVmLayoutDistribution
'GRAALVM_UNKNOWN_STAGE1' has layout:
{'<jdk_base>/': ['file:GRAALVM-README.md',
                 'link:jre/lib/svm/LICENSE_NATIVEIMAGE.txt',
                 'link:jre/languages/python/LICENSE_GRAALPYTHON.txt',
                 'link:jre/languages/python/3rd_party_licenses_graalpython.txt'],
 '<jdk_base>/./': ['extracted-dependency:vm:VM_GRAALVM_SUPPORT'],
 '<jdk_base>/bin/': ['link:../lib/installer/bin/gu',
                     'link:../jre/bin/native-image-configure',
                     'link:../jre/bin/native-image',
                     'link:../jre/bin/rebuild-images',
                     'link:../jre/bin/js',
                     'link:../jre/bin/node',
                     'link:../jre/bin/npm',
                     'extracted-dependency:tools:VISUALVM_PLATFORM_SPECIFIC/./bin/<exe:jvisualvm>',
                     'link:../jre/bin/graalpython',
                     'link:../jre/bin/lli'],
 '<jdk_base>/include/': ['extracted-dependency:truffle:TRUFFLE_NFI_NATIVE/include/*'],
 '<jdk_base>/lib/installer/': ['dependency:vm:INSTALLER',
                               {'_str_': 'dependency:vm:INSTALLER/*.src.zip',
                                'dependency': 'vm:INSTALLER',
                                'if_stripped': 'exclude',
                                'optional': True,
                                'path': '*.src.zip',
                                'source_type': 'dependency'},
                               'extracted-dependency:vm:INSTALLER_GRAALVM_SUPPORT'],
 '<jdk_base>/lib/visualvm/': ['extracted-dependency:tools:VISUALVM_GRAALVM_SUPPORT'],
 '<jdk_base>/release': ['string:OS_NAME=linux\nOS_ARCH=amd64\nSOURCE="compiler:134549ccf4d3130f88b52b3f5738934845fedce7 graal-js:134549ccf4d3130f88b52b3f5738934845fedce7 graal-nodejs:134549ccf4d3130f88b52b3f5738934845fedce7 graalpython:134549ccf4d3130f88b52b3f5738934845fedce7 regex:134549ccf4d3130f88b52b3f5738934845fedce7 sdk:134549ccf4d3130f88b52b3f5738934845fedce7 substratevm:134549ccf4d3130f88b52b3f5738934845fedce7 sulong:134549ccf4d3130f88b52b3f5738934845fedce7 tools:134549ccf4d3130f88b52b3f5738934845fedce7 truffle:134549ccf4d3130f88b52b3f5738934845fedce7 vm:134549ccf4d3130f88b52b3f5738934845fedce7"\nCOMMIT_INFO={"compiler": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "graal-js": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "graal-nodejs": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "graalpython": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "regex": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "sdk": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "substratevm": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "sulong": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "tools": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "truffle": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}, "vm": {"commit.committer": "nixbld@localhost", "commit.committer-ts": 1577341162, "commit.rev": "134549ccf4d3130f88b52b3f5738934845fedce7"}}\nGRAALVM_VERSION=19.1.1'],
 '<jre_base>/bin/': ['link:../lib/svm/bin/native-image-configure',
                     'link:../lib/svm/bin/native-image',
                     'link:../lib/svm/bin/rebuild-images',
                     'link:../languages/js/bin/js',
                     'link:../languages/js/bin/node',
                     'link:../languages/js/bin/npm',
                     'link:../languages/python/bin/graalpython',
                     'link:../languages/llvm/bin/lli'],
 '<jre_base>/languages/js/': ['dependency:graal-js:GRAALJS',
                              'dependency:graal-js:ICU4J',
                              'dependency:graal-js:ASM-6.2.1',
                              'dependency:graal-js:ASM_TREE-6.2.1',
                              'dependency:graal-js:ASM_ANALYSIS-6.2.1',
                              'dependency:graal-js:ASM_COMMONS-6.2.1',
                              'dependency:graal-js:ASM_UTIL-6.2.1',
                              {'_str_': 'dependency:graal-js:GRAALJS/*.src.zip',
                               'dependency': 'graal-js:GRAALJS',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ICU4J/*.src.zip',
                               'dependency': 'graal-js:ICU4J',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_TREE-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_TREE-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_ANALYSIS-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_ANALYSIS-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_COMMONS-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_COMMONS-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              {'_str_': 'dependency:graal-js:ASM_UTIL-6.2.1/*.src.zip',
                               'dependency': 'graal-js:ASM_UTIL-6.2.1',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              'extracted-dependency:graal-js:GRAALJS_GRAALVM_SUPPORT',
                              'extracted-dependency:graal-js:ICU4J-DIST',
                              'dependency:graal-nodejs:TRUFFLENODE',
                              {'_str_': 'dependency:graal-nodejs:TRUFFLENODE/*.src.zip',
                               'dependency': 'graal-nodejs:TRUFFLENODE',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              'extracted-dependency:graal-nodejs:TRUFFLENODE_GRAALVM_SUPPORT'],
 '<jre_base>/languages/js/bin/js': ['dependency:js.image-bash-stage1'],
 '<jre_base>/languages/llvm/': ['dependency:sulong:SULONG',
                                {'_str_': 'dependency:sulong:SULONG/*.src.zip',
                                 'dependency': 'sulong:SULONG',
                                 'if_stripped': 'exclude',
                                 'optional': True,
                                 'path': '*.src.zip',
                                 'source_type': 'dependency'},
                                'extracted-dependency:sulong:SULONG_HOME',
                                'extracted-dependency:sulong:SULONG_GRAALVM_DOCS'],
 '<jre_base>/languages/llvm/bin/lli': ['dependency:lli.image-bash-stage1'],
 '<jre_base>/languages/nfi/': ['dependency:truffle:TRUFFLE_NFI',
                               {'_str_': 'dependency:truffle:TRUFFLE_NFI/*.src.zip',
                                'dependency': 'truffle:TRUFFLE_NFI',
                                'if_stripped': 'exclude',
                                'optional': True,
                                'path': '*.src.zip',
                                'source_type': 'dependency'},
                               'extracted-dependency:truffle:TRUFFLE_NFI_GRAALVM_SUPPORT'],
 '<jre_base>/languages/python/': ['dependency:graalpython:GRAALPYTHON',
                                  {'_str_': 'dependency:graalpython:GRAALPYTHON/*.src.zip',
                                   'dependency': 'graalpython:GRAALPYTHON',
                                   'if_stripped': 'exclude',
                                   'optional': True,
                                   'path': '*.src.zip',
                                   'source_type': 'dependency'},
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_SUPPORT',
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_DOCS',
                                  'extracted-dependency:graalpython:GRAALPYTHON_GRAALVM_LICENSES'],
 '<jre_base>/languages/python/bin/graalpython': ['dependency:graalpython.image-bash-stage1'],
 '<jre_base>/languages/regex/': ['dependency:regex:TREGEX',
                                 {'_str_': 'dependency:regex:TREGEX/*.src.zip',
                                  'dependency': 'regex:TREGEX',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 'extracted-dependency:regex:TREGEX_GRAALVM_SUPPORT'],
 '<jre_base>/lib//svm/macros/junit/': ['extracted-dependency:substratevm:NATIVE_IMAGE_JUNIT_SUPPORT'],
 '<jre_base>/lib//svm/macros/junit/builder/': ['dependency:mx:JUNIT_TOOL',
                                               'dependency:mx:JUNIT',
                                               'dependency:mx:HAMCREST',
                                               {'_str_': 'dependency:mx:JUNIT_TOOL/*.src.zip',
                                                'dependency': 'mx:JUNIT_TOOL',
                                                'if_stripped': 'exclude',
                                                'optional': True,
                                                'path': '*.src.zip',
                                                'source_type': 'dependency'},
                                               {'_str_': 'dependency:mx:JUNIT/*.src.zip',
                                                'dependency': 'mx:JUNIT',
                                                'if_stripped': 'exclude',
                                                'optional': True,
                                                'path': '*.src.zip',
                                                'source_type': 'dependency'},
                                               {'_str_': 'dependency:mx:HAMCREST/*.src.zip',
                                                'dependency': 'mx:HAMCREST',
                                                'if_stripped': 'exclude',
                                                'optional': True,
                                                'path': '*.src.zip',
                                                'source_type': 'dependency'}],
 '<jre_base>/lib//svm/macros/truffle/': ['extracted-dependency:truffle:TRUFFLE_GRAALVM_SUPPORT'],
 '<jre_base>/lib/<arch>/': ['extracted-dependency:truffle:TRUFFLE_NFI_NATIVE/bin/<lib:trufflenfi>'],
 '<jre_base>/lib/<arch>/server/vm.properties': ['string:name=OpenJDK 64-Bit GraalVM 19.1.1'],
 '<jre_base>/lib/boot/': ['dependency:sdk:GRAAL_SDK',
                          'dependency:sdk:GRAAL_SDK/*.src.zip',
                          'dependency:graal-js:GRAALJS_SCRIPTENGINE',
                          {'_str_': 'dependency:graal-js:GRAALJS_SCRIPTENGINE/*.src.zip',
                           'dependency': 'graal-js:GRAALJS_SCRIPTENGINE',
                           'if_stripped': 'exclude',
                           'optional': True,
                           'path': '*.src.zip',
                           'source_type': 'dependency'}],
 '<jre_base>/lib/graal/': ['dependency:compiler:GRAAL_PROCESSOR_COMMON',
                           'dependency:compiler:GRAAL_OPTIONS_PROCESSOR',
                           'dependency:compiler:GRAAL_SERVICEPROVIDER_PROCESSOR',
                           'dependency:compiler:GRAAL_NODEINFO_PROCESSOR',
                           'dependency:compiler:GRAAL_REPLACEMENTS_PROCESSOR',
                           'dependency:compiler:GRAAL_COMPILER_MATCH_PROCESSOR',
                           {'_str_': 'dependency:compiler:GRAAL_PROCESSOR_COMMON/*.src.zip',
                            'dependency': 'compiler:GRAAL_PROCESSOR_COMMON',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_OPTIONS_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_OPTIONS_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_SERVICEPROVIDER_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_SERVICEPROVIDER_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_NODEINFO_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_NODEINFO_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_REPLACEMENTS_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_REPLACEMENTS_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_COMPILER_MATCH_PROCESSOR/*.src.zip',
                            'dependency': 'compiler:GRAAL_COMPILER_MATCH_PROCESSOR',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'}],
 '<jre_base>/lib/graalvm/': ['dependency:sdk:LAUNCHER_COMMON',
                             'dependency:sdk:LAUNCHER_COMMON/*.src.zip',
                             'dependency:substratevm:SVM_CONFIGURE',
                             {'_str_': 'dependency:substratevm:SVM_CONFIGURE/*.src.zip',
                              'dependency': 'substratevm:SVM_CONFIGURE',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:substratevm:SVM_DRIVER',
                             {'_str_': 'dependency:substratevm:SVM_DRIVER/*.src.zip',
                              'dependency': 'substratevm:SVM_DRIVER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:substratevm:SVM_AGENT',
                             {'_str_': 'dependency:substratevm:SVM_AGENT/*.src.zip',
                              'dependency': 'substratevm:SVM_AGENT',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:graal-js:GRAALJS_LAUNCHER',
                             {'_str_': 'dependency:graal-js:GRAALJS_LAUNCHER/*.src.zip',
                              'dependency': 'graal-js:GRAALJS_LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:graalpython:GRAALPYTHON-LAUNCHER',
                             {'_str_': 'dependency:graalpython:GRAALPYTHON-LAUNCHER/*.src.zip',
                              'dependency': 'graalpython:GRAALPYTHON-LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'},
                             'dependency:sulong:SULONG_LAUNCHER',
                             {'_str_': 'dependency:sulong:SULONG_LAUNCHER/*.src.zip',
                              'dependency': 'sulong:SULONG_LAUNCHER',
                              'if_stripped': 'exclude',
                              'optional': True,
                              'path': '*.src.zip',
                              'source_type': 'dependency'}],
 '<jre_base>/lib/jvmci/': ['dependency:compiler:GRAAL',
                           'dependency:compiler:GRAAL_MANAGEMENT',
                           {'_str_': 'dependency:compiler:GRAAL/*.src.zip',
                            'dependency': 'compiler:GRAAL',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'},
                           {'_str_': 'dependency:compiler:GRAAL_MANAGEMENT/*.src.zip',
                            'dependency': 'compiler:GRAAL_MANAGEMENT',
                            'if_stripped': 'exclude',
                            'optional': True,
                            'path': '*.src.zip',
                            'source_type': 'dependency'}],
 '<jre_base>/lib/jvmci/compiler-name': ['string:graal'],
 '<jre_base>/lib/jvmci/parentClassLoader.classpath': ['string:../truffle/truffle-api.jar:../truffle/locator.jar'],
 '<jre_base>/lib/polyglot/': ['dependency:substratevm:POLYGLOT_NATIVE_API',
                              {'_str_': 'dependency:substratevm:POLYGLOT_NATIVE_API/*.src.zip',
                               'dependency': 'substratevm:POLYGLOT_NATIVE_API',
                               'if_stripped': 'exclude',
                               'optional': True,
                               'path': '*.src.zip',
                               'source_type': 'dependency'},
                              'extracted-dependency:substratevm:POLYGLOT_NATIVE_API_HEADERS'],
 '<jre_base>/lib/svm/': ['dependency:substratevm:LIBRARY_SUPPORT',
                         {'_str_': 'dependency:substratevm:LIBRARY_SUPPORT/*.src.zip',
                          'dependency': 'substratevm:LIBRARY_SUPPORT',
                          'if_stripped': 'exclude',
                          'optional': True,
                          'path': '*.src.zip',
                          'source_type': 'dependency'},
                         'extracted-dependency:substratevm:SVM_GRAALVM_SUPPORT',
                         'extracted-dependency:substratevm:NATIVE_IMAGE_LICENSE_GRAALVM_SUPPORT',
                         'extracted-dependency:substratevm:NATIVE_IMAGE_GRAALVM_SUPPORT'],
 '<jre_base>/lib/svm/bin/native-image': ['dependency:native-image.image-bash-stage1'],
 '<jre_base>/lib/svm/bin/native-image-configure': ['dependency:native-image-configure.image-bash-stage1'],
 '<jre_base>/lib/svm/builder/': ['dependency:substratevm:SVM',
                                 'dependency:substratevm:OBJECTFILE',
                                 'dependency:substratevm:POINTSTO',
                                 {'_str_': 'dependency:substratevm:SVM/*.src.zip',
                                  'dependency': 'substratevm:SVM',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:substratevm:OBJECTFILE/*.src.zip',
                                  'dependency': 'substratevm:OBJECTFILE',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:substratevm:POINTSTO/*.src.zip',
                                  'dependency': 'substratevm:POINTSTO',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 'dependency:substratevm:SVM_LLVM',
                                 'dependency:compiler:GRAAL_LLVM',
                                 'dependency:compiler:LLVM_WRAPPER',
                                 'dependency:compiler:JAVACPP',
                                 'dependency:compiler:LLVM_PLATFORM_SPECIFIC',
                                 {'_str_': 'dependency:substratevm:SVM_LLVM/*.src.zip',
                                  'dependency': 'substratevm:SVM_LLVM',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:GRAAL_LLVM/*.src.zip',
                                  'dependency': 'compiler:GRAAL_LLVM',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:LLVM_WRAPPER/*.src.zip',
                                  'dependency': 'compiler:LLVM_WRAPPER',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:JAVACPP/*.src.zip',
                                  'dependency': 'compiler:JAVACPP',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'},
                                 {'_str_': 'dependency:compiler:LLVM_PLATFORM_SPECIFIC/*.src.zip',
                                  'dependency': 'compiler:LLVM_PLATFORM_SPECIFIC',
                                  'if_stripped': 'exclude',
                                  'optional': True,
                                  'path': '*.src.zip',
                                  'source_type': 'dependency'}],
 '<jre_base>/lib/svm/macros/graalpython-launcher/': ['dependency:graalpython-launcher_native-image.properties',
                                                     'dependency:graalpython-launcher_native-image.properties/polyglot.config'],
 '<jre_base>/lib/svm/macros/js-launcher/': ['dependency:js-launcher_native-image.properties',
                                            'dependency:js-launcher_native-image.properties/polyglot.config'],
 '<jre_base>/lib/svm/macros/lli-launcher/': ['dependency:lli-launcher_native-image.properties',
                                             'dependency:lli-launcher_native-image.properties/polyglot.config'],
 '<jre_base>/lib/svm/macros/native-image-agent-library/': ['dependency:native-image-agent-library_native-image.properties'],
 '<jre_base>/lib/svm/macros/native-image-configure-launcher/': ['dependency:native-image-configure-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/native-image-launcher/': ['dependency:native-image-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/polyglot-launcher/': ['dependency:polyglot-launcher_native-image.properties'],
 '<jre_base>/lib/svm/macros/polyglot-library/': ['dependency:polyglot-library_native-image.properties'],
 '<jre_base>/lib/truffle/': ['dependency:truffle:TRUFFLE_API',
                             'dependency:truffle:TRUFFLE_API/*.src.zip',
                             'dependency:truffle:TRUFFLE_DSL_PROCESSOR',
                             'dependency:truffle:TRUFFLE_DSL_PROCESSOR/*.src.zip',
                             'dependency:truffle:TRUFFLE_TCK',
                             'dependency:truffle:TRUFFLE_TCK/*.src.zip',
                             'dependency:LOCATOR',
                             'dependency:LOCATOR/*.src.zip'],
 '<jre_base>/tools/chromeinspector/': ['dependency:tools:CHROMEINSPECTOR',
                                       {'_str_': 'dependency:tools:CHROMEINSPECTOR/*.src.zip',
                                        'dependency': 'tools:CHROMEINSPECTOR',
                                        'if_stripped': 'exclude',
                                        'optional': True,
                                        'path': '*.src.zip',
                                        'source_type': 'dependency'},
                                       'extracted-dependency:tools:CHROMEINSPECTOR_GRAALVM_SUPPORT'],
 '<jre_base>/tools/profiler/': ['dependency:tools:TRUFFLE_PROFILER',
                                {'_str_': 'dependency:tools:TRUFFLE_PROFILER/*.src.zip',
                                 'dependency': 'tools:TRUFFLE_PROFILER',
                                 'if_stripped': 'exclude',
                                 'optional': True,
                                 'path': '*.src.zip',
                                 'source_type': 'dependency'},
                                'extracted-dependency:tools:TRUFFLE_PROFILER_GRAALVM_SUPPORT'],
 'graalvm-unknown-19.1.1': [{'_str_': 'file:/build/jvmci8',
                             'exclude': ['/build/jvmci8/COPYRIGHT',
                                         '/build/jvmci8/LICENSE',
                                         '/build/jvmci8/release',
                                         '/build/jvmci8/bin/jvisualvm',
                                         '/build/jvmci8/bin/jvisualvm.exe',
                                         '/build/jvmci8/lib/visualvm',
                                         '/build/jvmci8/jre/lib/amd64/hsdis-amd64.so'],
                             'path': '/build/jvmci8',
                             'source_type': 'file'}]}
[project com.oracle.truffle.dsl.processor.jdk9 was removed as JDK 9 is not available]
[com.oracle.truffle.dsl.processor.jdk9 was removed from distribution TRUFFLE_DSL_PROCESSOR_INTERNAL]
[com.oracle.truffle.dsl.processor.jdk9 was removed from distribution TRUFFLE_DSL_PROCESSOR_INTEROP_INTERNAL]
[com.oracle.truffle.dsl.processor.jdk9 was removed from distribution TRUFFLE_DSL_PROCESSOR]
[project org.graalvm.libgraal.jdk11 was removed as JDK 11 is not available]
[project org.graalvm.libgraal.jdk13 was removed as JDK 13 is not available]
[project org.graalvm.compiler.serviceprovider.jdk11 was removed as JDK 11 is not available]
[project org.graalvm.compiler.serviceprovider.jdk13 was removed as JDK 13 is not available]
[project org.graalvm.compiler.hotspot.jdk11 was removed as JDK 11 is not available]
[project org.graalvm.compiler.hotspot.jdk12 was removed as JDK 12 is not available]
[project org.graalvm.compiler.hotspot.jdk13 was removed as JDK 13 is not available]
[project org.graalvm.compiler.lir.aarch64.jdk11 was removed as JDK 11 is not available]
[project org.graalvm.compiler.truffle.runtime.serviceprovider.jdk9 was removed as JDK 9 is not available]
[project org.graalvm.compiler.truffle.runtime.hotspot.jdk9 was removed as JDK 9 is not available]
[org.graalvm.libgraal.jdk11 was removed from distribution GRAAL]
[org.graalvm.libgraal.jdk13 was removed from distribution GRAAL]
[org.graalvm.compiler.serviceprovider.jdk11 was removed from distribution GRAAL]
[org.graalvm.compiler.serviceprovider.jdk13 was removed from distribution GRAAL]
[org.graalvm.compiler.hotspot.jdk11 was removed from distribution GRAAL]
[org.graalvm.compiler.hotspot.jdk12 was removed from distribution GRAAL]
[org.graalvm.compiler.hotspot.jdk13 was removed from distribution GRAAL]
[org.graalvm.compiler.lir.aarch64.jdk11 was removed from distribution GRAAL]
[org.graalvm.compiler.truffle.runtime.serviceprovider.jdk9 was removed from distribution GRAAL]
[org.graalvm.compiler.truffle.runtime.hotspot.jdk9 was removed from distribution GRAAL]
[com.oracle.svm.native.jvm.windows removed: only windows is supported]
[com.oracle.svm.native.jvm.windows was removed from distribution SVM_HOSTED_NATIVE]
[project com.oracle.svm.util.jdk11 was removed as JDK 11 is not available]
[com.oracle.svm.util.jdk11 was removed from distribution POINTSTO]
[project com.oracle.svm.core.jdk11 was removed as JDK 11 is not available]
[project com.oracle.svm.core.posix.jdk11 was removed as JDK 11 is not available]
[com.oracle.svm.core.jdk11 was removed from distribution SVM]
[com.oracle.svm.core.posix.jdk11 was removed from distribution SVM]
[project org.graalvm.compiler.hotspot.management.jdk11 was removed as JDK 11 is not available]
[project org.graalvm.compiler.hotspot.management.jdk13 was removed as JDK 13 is not available]
[org.graalvm.compiler.hotspot.management.jdk11 was removed from distribution GRAAL_MANAGEMENT]
[org.graalvm.compiler.hotspot.management.jdk13 was removed from distribution GRAAL_MANAGEMENT]
[project jdk.tools.jaotc.binformat was removed as JDK 11 is not available]
[project jdk.tools.jaotc was removed as JDK 11 is not available]
[project org.graalvm.compiler.replacements.jdk12.test was removed as JDK 12 is not available]
[project org.graalvm.compiler.core.jdk9.test was removed as JDK 9 is not available]
[project org.graalvm.compiler.hotspot.jdk9.test was removed as JDK 9 is not available]
[project org.graalvm.compiler.replacements.jdk9.test was removed as JDK 9 is not available]
[project jdk.tools.jaotc.test was removed as JDK 11 is not available]
[org.graalvm.compiler.serviceprovider.jdk11 was removed from distribution GRAAL_SERVICEPROVIDER]
[org.graalvm.compiler.serviceprovider.jdk13 was removed from distribution GRAAL_SERVICEPROVIDER]
[org.graalvm.compiler.lir.aarch64.jdk11 was removed from distribution GRAAL_RUNTIME]
[project org.graalvm.compiler.replacements.jdk9_11.test was removed as JDK 9 is not available]
[org.graalvm.compiler.truffle.runtime.serviceprovider.jdk9 was removed from distribution GRAAL_TRUFFLE_RUNTIME]
[org.graalvm.compiler.replacements.jdk9.test was removed from distribution GRAAL_TEST]
[org.graalvm.compiler.replacements.jdk9_11.test was removed from distribution GRAAL_TEST]
[org.graalvm.compiler.replacements.jdk12.test was removed from distribution GRAAL_TEST]
[org.graalvm.compiler.core.jdk9.test was removed from distribution GRAAL_TEST]
[org.graalvm.compiler.hotspot.jdk9.test was removed from distribution GRAAL_TEST]
[org.graalvm.libgraal.jdk11 was removed from distribution GRAAL_LIBGRAAL]
[org.graalvm.libgraal.jdk13 was removed from distribution GRAAL_LIBGRAAL]
[com.oracle.svm.core.jdk11 was removed from distribution SVM_CORE]
[jdk.tools.jaotc was removed from distribution JAOTC]
[distribution JAOTC was removed as all its dependencies were removed]
[jdk.tools.jaotc.test was removed from distribution JAOTC_TEST]
[JAOTC was removed from distribution JAOTC_TEST]
[distribution JAOTC_TEST was removed as all its dependencies were removed]
[org.graalvm.compiler.hotspot.jdk11 was removed from distribution GRAAL_HOTSPOT]
[org.graalvm.compiler.hotspot.jdk12 was removed from distribution GRAAL_HOTSPOT]
[org.graalvm.compiler.hotspot.jdk13 was removed from distribution GRAAL_HOTSPOT]
[org.graalvm.libgraal.jdk11 was removed from distribution GRAAL_TRUFFLE_RUNTIME_HOTSPOT]
[org.graalvm.libgraal.jdk13 was removed from distribution GRAAL_TRUFFLE_RUNTIME_HOTSPOT]
[org.graalvm.compiler.truffle.runtime.hotspot.jdk9 was removed from distribution GRAAL_TRUFFLE_RUNTIME_HOTSPOT]
[com.oracle.svm.core.jdk11 was removed from distribution SVM_HOSTED]
build: Checking SubstrateVM requirements for building ...
Write file /build/source/substratevm/src/com.oracle.svm.driver/resources/graal-compiler-flags-versions.config
Write file /build/source/substratevm/src/com.oracle.svm.driver/resources/graal-compiler-flags-11.config
Write file /build/source/substratevm/src/com.oracle.svm.driver/resources/graal-compiler-flags-8.config
Write file /build/source/substratevm/src/com.oracle.svm.driver/resources/graal-compiler-flags-13.config
JAVA_HOME: /build/jvmci8
EXTRA_JAVA_HOMES:
Dependencies removed from build:
 project com.oracle.truffle.dsl.processor.jdk9 was removed as JDK 9 is not available
 project org.graalvm.libgraal.jdk11 was removed as JDK 11 is not available
 project org.graalvm.libgraal.jdk13 was removed as JDK 13 is not available
 project org.graalvm.compiler.serviceprovider.jdk11 was removed as JDK 11 is not available
 project org.graalvm.compiler.serviceprovider.jdk13 was removed as JDK 13 is not available
 project org.graalvm.compiler.hotspot.jdk11 was removed as JDK 11 is not available
 project org.graalvm.compiler.hotspot.jdk12 was removed as JDK 12 is not available
 project org.graalvm.compiler.hotspot.jdk13 was removed as JDK 13 is not available
 project org.graalvm.compiler.lir.aarch64.jdk11 was removed as JDK 11 is not available
 project org.graalvm.compiler.truffle.runtime.serviceprovider.jdk9 was removed as JDK 9 is not available
 project org.graalvm.compiler.truffle.runtime.hotspot.jdk9 was removed as JDK 9 is not available
 com.oracle.svm.native.jvm.windows removed: only windows is supported
 project com.oracle.svm.util.jdk11 was removed as JDK 11 is not available
 project com.oracle.svm.core.jdk11 was removed as JDK 11 is not available
 project com.oracle.svm.core.posix.jdk11 was removed as JDK 11 is not available
 project org.graalvm.compiler.hotspot.management.jdk11 was removed as JDK 11 is not available
 project org.graalvm.compiler.hotspot.management.jdk13 was removed as JDK 13 is not available
 project jdk.tools.jaotc.binformat was removed as JDK 11 is not available
 project jdk.tools.jaotc was removed as JDK 11 is not available
 project org.graalvm.compiler.replacements.jdk12.test was removed as JDK 12 is not available
 project org.graalvm.compiler.core.jdk9.test was removed as JDK 9 is not available
 project org.graalvm.compiler.hotspot.jdk9.test was removed as JDK 9 is not available
 project org.graalvm.compiler.replacements.jdk9.test was removed as JDK 9 is not available
 project jdk.tools.jaotc.test was removed as JDK 11 is not available
 project org.graalvm.compiler.replacements.jdk9_11.test was removed as JDK 9 is not available
 distribution JAOTC was removed as all its dependencies were removed
 distribution JAOTC_TEST was removed as all its dependencies were removed
Non-default dependencies removed from build (use mx build --all to build them):
 com.oracle.truffle.llvm.tests.interop
 com.oracle.truffle.llvm.tests.irdebug
 parserTorture
 gcc_fortran
 com.oracle.truffle.llvm.tests.sulongavx
 com.oracle.truffle.llvm.pipe.native
 com.oracle.truffle.llvm.test.native
 com.oracle.truffle.llvm.tests.bitcodeformat
 gcc_c
 com.oracle.truffle.llvm.pipe
 com.oracle.truffle.llvm.tests.sulongcpp
 nwcc
 inlineassemblytests
 com.oracle.truffle.llvm.tests.sulong
 com.oracle.truffle.llvm.tests.libc
 other
 com.oracle.truffle.llvm.tests.other
 site-packages
 com.oracle.truffle.llvm.tests.debug
 llvm
 com.oracle.truffle.llvm.tests.bitcode
 shootout
 gcc_cpp
 JACOCOREPORT_0.8.4
 SULONG_TEST_SUITES
 SULONG_TEST
 SULONG_TEST_NATIVE
[created/updated /build/mxbuild/mx/.jdk1.8.0_222/ClasspathDump.class]
Starting daemon for /build/jvmci8/bin/java [-d64]
Cleaning /build/mxbuild/mx/java/com.oracle.mxtool.compilerserver/bin...
Compiling com.oracle.mxtool.compilerserver with javac(JDK 1.8)... [/build/mxbuild/mx/java/com.oracle.mxtool.compilerserver/bin/com/oracle/mxtool/compilerserver/CompilerDaemon.class does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.Cv9dHb GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
/build/jvmci8/bin/javac -J-d64 -g -d /build/mxbuild/mx/java/com.oracle.mxtool.compilerserver/bin -classpath '' -proc:none -target 1.7 -source 1.7 @/build/mxbuild/mx/java/com.oracle.mxtool.compilerserver/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Finished Compiling com.oracle.mxtool.compilerserver with javac(JDK 1.8)
/build/jvmci8/bin/java -d64 -cp /build/mxbuild/mx/java/com.oracle.mxtool.compilerserver/bin:/build/jvmci8/lib/tools.jar com.oracle.mxtool.compilerserver.JavacDaemon -v -j 24
Started server on port 42561 [24 threads]
[Started javac-daemon on port 42561 for Java 1.8.0_222 (1.8) from /build/jvmci8]
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.api.directives/bin...
Compiling org.graalvm.compiler.api.directives with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.api.directives/bin/org/graalvm/compiler/api/directives/GraalDirectives.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.api.directives/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.api.directives/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.api.directives/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.api.directives/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo/bin...
Compiling org.graalvm.compiler.nodeinfo with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo/bin/org/graalvm/compiler/nodeinfo/StructuralInput.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/sdk/src/org.graalvm.collections/bin...
Compiling org.graalvm.collections with javac-daemon(JDK 1.8)... [/build/mxbuild/sdk/src/org.graalvm.collections/bin/org/graalvm/collections/EconomicMap.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/sdk/src/org.graalvm.collections/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.collections/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/sdk/src/org.graalvm.collections/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.collections/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.graphio/bin...
Compiling org.graalvm.graphio with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.graphio/bin/org/graalvm/graphio/GraphOutput.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.graphio/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.graphio/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.graphio/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.graphio/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/graal-js/src/com.oracle.truffle.js.annotations/bin...
Compiling com.oracle.truffle.js.annotations with javac-daemon(JDK 1.8)... [/build/mxbuild/graal-js/src/com.oracle.truffle.js.annotations/bin/com/oracle/truffle/js/annotations/GenerateProxy.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/graal-js/src/com.oracle.truffle.js.annotations/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/graal-js/src/com.oracle.truffle.js.annotations/javafilelist.txt -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/graal-js/src/com.oracle.truffle.js.annotations/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/graal-js/src/com.oracle.truffle.js.annotations/javafilelist.txt -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/graal-js/src/com.oracle.truffle.js.runtime.doubleconv/bin...
Compiling com.oracle.truffle.js.runtime.doubleconv with javac-daemon(JDK 1.8)... [/build/mxbuild/graal-js/src/com.oracle.truffle.js.runtime.doubleconv/bin/com/oracle/truffle/js/runtime/doubleconv/FixedDtoa.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/graal-js/src/com.oracle.truffle.js.runtime.doubleconv/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/graal-js/src/com.oracle.truffle.js.runtime.doubleconv/javafilelist.txt -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/graal-js/src/com.oracle.truffle.js.runtime.doubleconv/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/graal-js/src/com.oracle.truffle.js.runtime.doubleconv/javafilelist.txt -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Archiving GRAALJS_GRAALVM_SUPPORT... [/build/mxbuild/graal-js/dists/graaljs-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.dajBMB GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/mxgitcache/graaljs/graal-js/mx.graal-js/native-image.properties
Creating native-image.properties for graalpython-launcher... [/build/mxbuild/vm/native-image.properties/graalpython-launcher/native-image.properties does not exist]
Composing classpath for ['graalpython:GRAALPYTHON-LAUNCHER']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
- graalpython:GRAALPYTHON-LAUNCHER
Archiving GRAALPYTHON_GRAALVM_LICENSES... [/build/mxbuild/graalpython/linux-amd64/dists/graalpython-graalvm-licenses.tar does not exist]
[Files are already on disk - skipping python-lib]
Composing classpath for ['graalpython:GRAALPYTHON-LAUNCHER']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
- graalpython:GRAALPYTHON-LAUNCHER
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.QwjIGI GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/mxgitcache/graalpython/LICENSE
Finished Creating native-image.properties for graalpython-launcher
Creating native-image.properties for lli-launcher... [/build/mxbuild/vm/native-image.properties/lli-launcher/native-image.properties does not exist]
Composing classpath for ['sulong:SULONG_LAUNCHER']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
- sulong:SULONG_LAUNCHER
Creating native-image.properties for native-image-configure-launcher... [/build/mxbuild/vm/native-image.properties/native-image-configure-launcher/native-image.properties does not exist]
Composing classpath for ['sulong:SULONG_LAUNCHER']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
- sulong:SULONG_LAUNCHER
Creating native-image.properties for polyglot-launcher... [/build/mxbuild/vm/native-image.properties/polyglot-launcher/native-image.properties does not exist]
Finished Creating native-image.properties for lli-launcher
Composing classpath for ['sdk:LAUNCHER_COMMON']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
Composing classpath for ['substratevm:SVM_CONFIGURE']. Entries:
- sdk:GRAAL_SDK
- substratevm:OBJECTFILE
- truffle:TRUFFLE_API
- compiler:JVMCI_SERVICES
- compiler:JVMCI_API
- compiler:JVMCI_HOTSPOT
- compiler:GRAAL
- substratevm:POINTSTO
- mx:HAMCREST
- mx:JUNIT
- mx:JUNIT_TOOL
- truffle:TRUFFLE_NFI
- substratevm:SVM
- truffle:JLINE
- substratevm:LIBRARY_SUPPORT
- substratevm:SVM_CONFIGURE
Archiving TREGEX_GRAALVM_SUPPORT... [/build/mxbuild/regex/dists/tregex-graalvm-support.tar does not exist]
Archiving NATIVE_IMAGE_JUNIT_SUPPORT... [/build/mxbuild/substratevm/dists/native-image-junit-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.0NIfzU GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/regex/mx.regex/native-image.properties
Archiving SULONG_GRAALVM_DOCS... [/build/mxbuild/sulong/linux-amd64/dists/sulong-graalvm-docs.tar does not exist]
Composing classpath for ['sdk:LAUNCHER_COMMON']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.Qjnrri GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/sulong/mx.sulong/native-image.properties
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.jjv2t1 GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/substratevm/mx.substratevm/macro-junit.properties
Finished Creating native-image.properties for polyglot-launcher
Create/update SHA1 cache file /build/source/tools/lib/nanohttpd-2.3.1.jar.sha1
Finished Downloading NanoHTTPD
Create/update SHA1 cache file /build/source/tools/lib/Java-WebSocket-1.3.9.jar.sha1
Finished Downloading Java-WebSocket
Cleaning /build/mxbuild/sdk/src/org.graalvm.options/bin...
Compiling org.graalvm.options with javac-daemon(JDK 1.8)... [/build/mxbuild/sdk/src/org.graalvm.options/bin/org/graalvm/options/OptionDescriptor.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/sdk/src/org.graalvm.options/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.options/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/sdk/src/org.graalvm.options/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.options/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Finished Downloading NINJA_SYNTAX
WARNING: Skipping known missing dependency JLINE when building classpath for ['substratevm:SVM_CONFIGURE']
Archiving GRAALPYTHON_GRAALVM_DOCS... [/build/mxbuild/graalpython/dists/graalpython-graalvm-docs.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.caNd4k GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/mxgitcache/graalpython/README.md
Creating native-image.properties for js-launcher... [/build/mxbuild/vm/native-image.properties/js-launcher/native-image.properties does not exist]
Composing classpath for ['graal-js:GRAALJS_LAUNCHER']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
- graal-js:GRAALJS_LAUNCHER
Finished Creating native-image.properties for native-image-configure-launcher
Creating native-image.properties for native-image-launcher... [/build/mxbuild/vm/native-image.properties/native-image-launcher/native-image.properties does not exist]
Archiving NATIVE_IMAGE_GRAALVM_SUPPORT... [/build/mxbuild/substratevm/linux-amd64/dists/native-image-graalvm-support.tar does not exist]
Composing classpath for ['graal-js:GRAALJS_LAUNCHER']. Entries:
- sdk:GRAAL_SDK
- sdk:LAUNCHER_COMMON
- graal-js:GRAALJS_LAUNCHER
Finished Creating native-image.properties for js-launcher
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.kTgYUz GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/substratevm/mx.substratevm/rebuild-images.sh
Composing classpath for ['substratevm:SVM_DRIVER']. Entries:
- sdk:GRAAL_SDK
- substratevm:OBJECTFILE
- truffle:TRUFFLE_API
- compiler:JVMCI_SERVICES
- compiler:JVMCI_API
- compiler:JVMCI_HOTSPOT
- compiler:GRAAL
- substratevm:POINTSTO
- mx:HAMCREST
- mx:JUNIT
- mx:JUNIT_TOOL
- truffle:TRUFFLE_NFI
- substratevm:SVM
- truffle:JLINE
- substratevm:LIBRARY_SUPPORT
- substratevm:SVM_DRIVER
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin...
Compiling org.graalvm.compiler.processor with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin/org/graalvm/compiler/processor/SuppressFBWarnings.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/graal-js/src/com.oracle.truffle.js.codec/bin...
Compiling com.oracle.truffle.js.codec with javac-daemon(JDK 1.8)... [/build/mxbuild/graal-js/src/com.oracle.truffle.js.codec/bin/com/oracle/truffle/js/codec/BinaryEncoder.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/graal-js/src/com.oracle.truffle.js.codec/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/graal-js/src/com.oracle.truffle.js.codec/javafilelist.txt -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Archiving SULONG_LEGACY... [/build/mxbuild/sulong/dists/sulong-legacy.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.q3Wu_L GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/sulong/include/truffle.h
Compiling -g -d /build/mxbuild/graal-js/src/com.oracle.truffle.js.codec/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/graal-js/src/com.oracle.truffle.js.codec/javafilelist.txt -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Creating native-image.properties for polyglot-library... [/build/mxbuild/vm/native-image.properties/polyglot-library/native-image.properties does not exist]
Archiving CHROMEINSPECTOR_GRAALVM_SUPPORT... [/build/mxbuild/tools/dists/chromeinspector-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.lo4dGC GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/tools/mx.tools/tools-chromeinspector.properties
Composing classpath for ['substratevm:POLYGLOT_NATIVE_API', 'graal-nodejs:TRUFFLENODE']. Entries:
- sdk:GRAAL_SDK
- substratevm:OBJECTFILE
- truffle:TRUFFLE_API
- compiler:JVMCI_SERVICES
- compiler:JVMCI_API
- compiler:JVMCI_HOTSPOT
- compiler:GRAAL
- substratevm:POINTSTO
- mx:HAMCREST
- mx:JUNIT
- mx:JUNIT_TOOL
- truffle:TRUFFLE_NFI
- substratevm:SVM
- substratevm:POLYGLOT_NATIVE_API
- regex:TREGEX
- graal-js:ASM-6.2.1
- graal-js:ASM_TREE-6.2.1
- graal-js:ASM_ANALYSIS-6.2.1
- graal-js:ASM_COMMONS-6.2.1
- graal-js:ASM_UTIL-6.2.1
- graal-js:ICU4J
- graal-js:GRAALJS
- sdk:LAUNCHER_COMMON
- graal-nodejs:TRUFFLENODE
Cleaning /build/mxbuild/sdk/src/org.graalvm.word/bin...
Compiling org.graalvm.word with javac-daemon(JDK 1.8)... [/build/mxbuild/sdk/src/org.graalvm.word/bin/org/graalvm/word/PointerBase.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/sdk/src/org.graalvm.word/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.word/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
WARNING: Skipping known missing dependency JLINE when building classpath for ['substratevm:SVM_DRIVER']
Archive icu4j-data... [/build/mxgitcache/graaljs/graal-js/lib/icu4j not found]
ICU4J dependency found in /nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/ICU4J_7a4d00d5ec5febd252a6182e8b6e87a0a9821f81/icu4j.jar
Compiling -g -d /build/mxbuild/sdk/src/org.graalvm.word/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.word/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Creating native-image.properties for native-image-agent-library... [/build/mxbuild/vm/native-image.properties/native-image-agent-library/native-image.properties does not exist]
Finished Creating native-image.properties for native-image-launcher
Composing classpath for ['substratevm:SVM_AGENT']. Entries:
- sdk:GRAAL_SDK
- substratevm:OBJECTFILE
- truffle:TRUFFLE_API
- compiler:JVMCI_SERVICES
- compiler:JVMCI_API
- compiler:JVMCI_HOTSPOT
- compiler:GRAAL
- substratevm:POINTSTO
- mx:HAMCREST
- mx:JUNIT
- mx:JUNIT_TOOL
- truffle:TRUFFLE_NFI
- substratevm:SVM
- truffle:JLINE
- substratevm:LIBRARY_SUPPORT
- substratevm:SVM_DRIVER
- substratevm:SVM_AGENT
Archiving NATIVE_IMAGE_LICENSE_GRAALVM_SUPPORT... [/build/mxbuild/substratevm/dists/native-image-license-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.iKWd5Y GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/substratevm/LICENSE.md
Create/update SHA1 cache file /build/source/tools/lib/nanohttpd-websocket-2.3.1.jar.sha1
Finished Downloading NanoHTTPD-WebSocket
Finished Creating native-image.properties for polyglot-library
WARNING: Skipping known missing dependency JLINE when building classpath for ['substratevm:SVM_AGENT']
Finished Creating native-image.properties for native-image-agent-library
Archiving TRUFFLE_PROFILER_GRAALVM_SUPPORT... [/build/mxbuild/tools/dists/truffle-profiler-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.L709FN GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/tools/mx.tools/tools-profiler.properties
Archiving TRUFFLE_GRAALVM_SUPPORT... [/build/mxbuild/truffle/dists/truffle-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.Jokz3x GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/truffle/mx.truffle/macro-truffle.properties
Cleaning /build/mxbuild/vm/src/org.graalvm.component.installer/bin...
Compiling org.graalvm.component.installer with javac-daemon(JDK 1.8)... [/build/mxbuild/vm/src/org.graalvm.component.installer/bin/META-INF/services/org.graalvm.component.installer.ComponentArchiveReader does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/vm/src/org.graalvm.component.installer/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/vm/src/org.graalvm.component.installer/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
WARNING:   File "/build/mxgitcache/graaljs/graal-js/mx.graal-js/suite.py", line 616 in definition of GRAALJS_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/mxgitcache/graaljs/graal-js/mx.graal-js/native-image.properties' in 'native-image.properties'
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.EVb4Et GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/mxgitcache/graaljs/graal-js/README.md
Compiling -g -d /build/mxbuild/vm/src/org.graalvm.component.installer/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/vm/src/org.graalvm.component.installer/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
WARNING:   File "/build/mxgitcache/graalpython/mx.graalpython/suite.py", line 383 in definition of GRAALPYTHON_GRAALVM_LICENSES:
Adding file which is not in the repository: '/build/mxgitcache/graalpython/LICENSE' in 'LICENSE_GRAALPYTHON.txt'
Result = 0
Finished Compiling com.oracle.truffle.js.annotations with javac-daemon(JDK 1.8)
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.4vTTFx GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/mxgitcache/graalpython/3rd_party_licenses.txt
WARNING:   File "/build/source/regex/mx.regex/suite.py", line 124 in definition of TREGEX_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/regex/mx.regex/native-image.properties' in 'native-image.properties'
WARNING:   File "/build/source/substratevm/mx.substratevm/suite.py", line 961 in definition of NATIVE_IMAGE_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/substratevm/mx.substratevm/rebuild-images.sh' in 'bin/rebuild-images'
Finished Archiving TREGEX_GRAALVM_SUPPORT
Finished Archiving NATIVE_IMAGE_GRAALVM_SUPPORT
WARNING:   File "/build/source/sulong/mx.sulong/suite.py", line 888 in definition of SULONG_GRAALVM_DOCS:
Adding file which is not in the repository: '/build/source/sulong/mx.sulong/native-image.properties' in './'
WARNING:   File "/build/source/substratevm/mx.substratevm/suite.py", line 979 in definition of NATIVE_IMAGE_JUNIT_SUPPORT:
Adding file which is not in the repository: '/build/source/substratevm/mx.substratevm/macro-junit.properties' in 'native-image.properties'
Finished Archiving NATIVE_IMAGE_JUNIT_SUPPORT
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.vbNOAi GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/sulong/README.md
WARNING:   File "/build/mxgitcache/graalpython/mx.graalpython/suite.py", line 373 in definition of GRAALPYTHON_GRAALVM_DOCS:
Adding file which is not in the repository: '/build/mxgitcache/graalpython/README.md' in 'README_GRAALPYTHON.md'
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.D_NaoU GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/mxgitcache/graalpython/doc
WARNING:   File "/build/source/substratevm/mx.substratevm/suite.py", line 970 in definition of NATIVE_IMAGE_LICENSE_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/substratevm/LICENSE.md' in 'LICENSE_NATIVEIMAGE.txt'
Finished Archiving NATIVE_IMAGE_LICENSE_GRAALVM_SUPPORT
Result = 0
Finished Compiling org.graalvm.compiler.api.directives with javac-daemon(JDK 1.8)
WARNING:   File "/build/source/tools/mx.tools/suite.py", line 202 in definition of CHROMEINSPECTOR_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/tools/mx.tools/tools-chromeinspector.properties' in 'native-image.properties'
Finished Archiving CHROMEINSPECTOR_GRAALVM_SUPPORT
WARNING:   File "/build/source/sulong/mx.sulong/suite.py", line 879 in definition of SULONG_LEGACY:
Adding file which is not in the repository: '/build/source/sulong/include/truffle.h' in './include/'
Finished Archiving SULONG_LEGACY
Checking whether to build com.oracle.truffle.llvm.libraries.bitcode with GNU Make
Result = 0
Finished Compiling com.oracle.truffle.js.codec with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.compiler.processor with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.compiler.nodeinfo with javac-daemon(JDK 1.8)
Directory: /build/mxbuild/sulong/linux-amd64/projects/com.oracle.truffle.llvm.libraries.bitcode
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.W95Xmn VPATH=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode OS=linux GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling CFLAGS='-Xclang -disable-O0-optnone' \
make MX_VERBOSE=y -f /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/Makefile -j 8 -q
Result = 0
Finished Compiling org.graalvm.word with javac-daemon(JDK 1.8)
Building com.oracle.truffle.llvm.libraries.bitcode with GNU Make... [rebuild needed by GNU Make]
Directory: /build/mxbuild/sulong/linux-amd64/projects/com.oracle.truffle.llvm.libraries.bitcode
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.2LS3QL VPATH=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode OS=linux GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling CFLAGS='-Xclang -disable-O0-optnone' \
make MX_VERBOSE=y -f /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/Makefile -j 8
clang -c -emit-llvm -o bin/assert.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/assert.noopt.bc -MMD -MP -MF deps/assert.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/assert.c
clang -c -emit-llvm -o bin/string.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/string.noopt.bc -MMD -MP -MF deps/string.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/string.c
clang -c -emit-llvm -o bin/fork.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/fork.noopt.bc -MMD -MP -MF deps/fork.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/fork.c
clang -c -emit-llvm -o bin/clone.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/clone.noopt.bc -MMD -MP -MF deps/clone.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/clone.c
clang -c -emit-llvm -o bin/sulong_dispose_context.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/sulong_dispose_context.noopt.bc -MMD -MP -MF deps/sulong_dispose_context.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/sulong_dispose_context.c
clang -c -emit-llvm -o bin/pthreads.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/pthreads.noopt.bc -MMD -MP -MF deps/pthreads.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/pthreads.c
clang -c -emit-llvm -o bin/abort.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/abort.noopt.bc -MMD -MP -MF deps/abort.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/abort.c
clang -c -emit-llvm -o bin/qsort.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/qsort.noopt.bc -MMD -MP -MF deps/qsort.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/qsort.c
Result = 0
Finished Compiling org.graalvm.options with javac-daemon(JDK 1.8)
Archiving INSTALLER_GRAALVM_SUPPORT... [/build/mxbuild/vm/linux-amd64/dists/installer-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.SrRYKL GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/vm/mx.vm/gu
WARNING:   File "/build/source/tools/mx.tools/suite.py", line 237 in definition of TRUFFLE_PROFILER_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/tools/mx.tools/tools-profiler.properties' in 'native-image.properties'
Finished Archiving TRUFFLE_PROFILER_GRAALVM_SUPPORT
WARNING:   File "/build/source/truffle/mx.truffle/suite.py", line 1021 in definition of TRUFFLE_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/truffle/mx.truffle/macro-truffle.properties' in 'native-image.properties'
Archiving TRUFFLE_NFI_GRAALVM_SUPPORT... [/build/mxbuild/truffle/dists/truffle-nfi-graalvm-support.tar does not exist]
Finished Archiving TRUFFLE_GRAALVM_SUPPORT
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.1DyULj GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/truffle/mx.truffle/language-nfi.properties
Cleaning /build/mxbuild/mx/java/com.oracle.mxtool.checkcopy/bin...
Compiling com.oracle.mxtool.checkcopy with javac-daemon(JDK 1.8)... [/build/mxbuild/mx/java/com.oracle.mxtool.checkcopy/bin/com/oracle/mxtool/checkcopy/CheckCopyright.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/mx/java/com.oracle.mxtool.checkcopy/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/mx/java/com.oracle.mxtool.checkcopy/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Archiving VM_GRAALVM_SUPPORT... [/build/mxbuild/vm/dists/vm-graalvm-support.tar does not exist]
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.foHCJo GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/vm/3rd_party_licenses_graalvm_ce.txt
Compiling -g -d /build/mxbuild/mx/java/com.oracle.mxtool.checkcopy/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/mx/java/com.oracle.mxtool.checkcopy/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
WARNING:   File "/build/mxgitcache/graaljs/graal-js/mx.graal-js/suite.py", line 616 in definition of GRAALJS_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/mxgitcache/graaljs/graal-js/README.md' in './'
Finished Archiving GRAALJS_GRAALVM_SUPPORT
Result = 0
clang -c -emit-llvm -o bin/memcpy.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/memcpy.noopt.bc -MMD -MP -MF deps/memcpy.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/memcpy.c
Finished Compiling org.graalvm.collections with javac-daemon(JDK 1.8)
[Files are already on disk - skipping sulong-doc]
clang -c -emit-llvm -o bin/complex.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/complex.noopt.bc -MMD -MP -MF deps/complex.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/complex.c
clang -c -emit-llvm -o bin/clock.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/clock.noopt.bc -MMD -MP -MF deps/clock.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/clock.c
3364 files extracted to /build/mxgitcache/graaljs/graal-js/lib/icu4j
Use the following parameters when invoking svm version of js to make ICU4J localization data available for the runtime:
-Dpolyglot.js.intl-402=true -Dcom.ibm.icu.impl.ICUBinary.dataPath=/build/mxgitcache/graaljs/graal-js/lib/icu4j/icudt
Cleaning /build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/bin...
Compiling com.oracle.truffle.llvm.pipe with javac-daemon(JDK 1.8)... [/build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/bin/com/oracle/truffle/llvm/pipe/CaptureNativeOutput.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/javafilelist.txt -h /build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/jni_gen -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Finished Archive icu4j-data
Compiling -g -d /build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/javafilelist.txt -h /build/mxbuild/sulong/projects/com.oracle.truffle.llvm.pipe/jni_gen -Xlint:none -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/bin...
Compiling org.graalvm.compiler.truffle.runtime.serviceprovider with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/bin/org/graalvm/compiler/truffle/runtime/serviceprovider/TruffleRuntimeServices.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
WARNING:   File "/build/mxgitcache/graalpython/mx.graalpython/suite.py", line 383 in definition of GRAALPYTHON_GRAALVM_LICENSES:
Adding file which is not in the repository: '/build/mxgitcache/graalpython/3rd_party_licenses.txt' in '3rd_party_licenses_graalpython.txt'
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/bin -classpath  -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Finished Archiving GRAALPYTHON_GRAALVM_LICENSES
clang -c -emit-llvm -o bin/builtin.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/builtin.noopt.bc -MMD -MP -MF deps/builtin.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/builtin.c
clang -c -emit-llvm -o bin/exit.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/exit.noopt.bc -MMD -MP -MF deps/exit.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/exit.c
[all files are up to date - skipping com.oracle.mxtool.compilerserver]
clang -c -emit-llvm -o bin/setjmp.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/setjmp.noopt.bc -MMD -MP -MF deps/setjmp.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/setjmp.c
clang -c -emit-llvm -o bin/crt0.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/crt0.noopt.bc -MMD -MP -MF deps/crt0.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/crt0.c
Result = 0
Archiving GRAAL_PROCESSOR_COMMON... [dependencies updated: org.graalvm.compiler.processor]
Finished Compiling org.graalvm.compiler.truffle.runtime.serviceprovider with javac-daemon(JDK 1.8)
[/build/mxbuild/compiler/dists/jdk1.8/graal-processor-common.jar: adding project org.graalvm.compiler.processor]
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider.processor/bin...
Compiling org.graalvm.compiler.serviceprovider.processor with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.compiler.processor]
Finished Archiving GRAAL_PROCESSOR_COMMON
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo.processor/bin...
Compiling org.graalvm.compiler.nodeinfo.processor with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.compiler.processor]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
WARNING:   File "/build/mxgitcache/graalpython/mx.graalpython/suite.py", line 373 in definition of GRAALPYTHON_GRAALVM_DOCS:
Adding file which is not in the repository: '/build/mxgitcache/graalpython/doc' in './'
WARNING:   File "/build/source/sulong/mx.sulong/suite.py", line 888 in definition of SULONG_GRAALVM_DOCS:
Adding file which is not in the repository: '/build/source/sulong/README.md' in './'
Archiving GRAALPYTHON_PYTHON_LIB... [/build/mxbuild/graalpython/dists/graalpython-python-lib.jar does not exist]
Finished Archiving SULONG_GRAALVM_DOCS
Finished Archiving GRAALPYTHON_GRAALVM_DOCS
[/build/mxbuild/graalpython/dists/graalpython-python-lib.jar: adding archivable project python-lib]
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.nodeinfo.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.options.processor/bin...
Compiling org.graalvm.compiler.options.processor with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.compiler.processor]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.options.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.options.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.options.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.options.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
clang -c -emit-llvm -o bin/stat.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/stat.noopt.bc -MMD -MP -MF deps/stat.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/stat.c
Archiving VISUALVM_GRAALVM_SUPPORT... [/build/mxbuild/tools/linux-amd64/dists/visualvm-graalvm-support.tar does not exist]
Result = 0
Finished Compiling com.oracle.truffle.llvm.pipe with javac-daemon(JDK 1.8)
Cleaning /build/mxbuild/sdk/src/org.graalvm.nativeimage/bin...
Compiling org.graalvm.nativeimage with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.word, org.graalvm.options]
/build/jvmci8/bin/javac -g -d /build/mxbuild/sdk/src/org.graalvm.nativeimage/bin -classpath /build/mxbuild/sdk/src/org.graalvm.word/bin:/build/mxbuild/sdk/src/org.graalvm.options/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.nativeimage/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.core.match.processor/bin...
Compiling org.graalvm.compiler.core.match.processor with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.compiler.processor]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.core.match.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.core.match.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/sdk/src/org.graalvm.nativeimage/bin -classpath /build/mxbuild/sdk/src/org.graalvm.word/bin:/build/mxbuild/sdk/src/org.graalvm.options/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.nativeimage/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.core.match.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.core.match.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Archiving GRAAL_NODEINFO... [dependencies updated: org.graalvm.compiler.nodeinfo]
[/build/mxbuild/compiler/dists/jdk1.8/graal-nodeinfo.jar: adding project org.graalvm.compiler.nodeinfo]
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.replacements.processor/bin...
Compiling org.graalvm.compiler.replacements.processor with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.compiler.processor]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.replacements.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.replacements.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.replacements.processor/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.processor/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.replacements.processor/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Result = 0
Finished Compiling com.oracle.truffle.js.runtime.doubleconv with javac-daemon(JDK 1.8)
Finished Archiving GRAAL_NODEINFO
Result = 0
Finished Compiling org.graalvm.graphio with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.compiler.serviceprovider.processor with javac-daemon(JDK 1.8)
clang -c -emit-llvm -o bin/exec.noopt.bc -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -MT bin/exec.noopt.bc -MMD -MP -MF deps/exec.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/src/exec.c
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/cxa_virtual.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/cxa_virtual.noopt.bc -MMD -MP -MF deps/cxa_virtual.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/cxa_virtual.cpp
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/cxa_exception.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/cxa_exception.noopt.bc -MMD -MP -MF deps/cxa_exception.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/cxa_exception.cpp
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/cxa_exception_storage.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/cxa_exception_storage.noopt.bc -MMD -MP -MF deps/cxa_exception_storage.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/cxa_exception_storage.cpp
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/private_typeinfo.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/private_typeinfo.noopt.bc -MMD -MP -MF deps/private_typeinfo.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/private_typeinfo.cpp
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/stdlib_exception.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/stdlib_exception.noopt.bc -MMD -MP -MF deps/stdlib_exception.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/stdlib_exception.cpp
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/stdlib_typeinfo.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/stdlib_typeinfo.noopt.bc -MMD -MP -MF deps/stdlib_typeinfo.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/stdlib_typeinfo.cpp
Result = 0
Finished Compiling com.oracle.mxtool.checkcopy with javac-daemon(JDK 1.8)
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
Result = 0
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/stdlib_stdexcept.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/stdlib_stdexcept.noopt.bc -MMD -MP -MF deps/stdlib_stdexcept.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/stdlib_stdexcept.cpp
Finished Compiling org.graalvm.compiler.options.processor with javac-daemon(JDK 1.8)
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
Result = 0
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/abort_message.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/abort_message.noopt.bc -MMD -MP -MF deps/abort_message.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/abort_message.cpp
Finished Compiling org.graalvm.compiler.nodeinfo.processor with javac-daemon(JDK 1.8)
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/stdlib_new_delete.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/stdlib_new_delete.noopt.bc -MMD -MP -MF deps/stdlib_new_delete.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/stdlib_new_delete.cpp
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
Finished Archiving GRAALPYTHON_PYTHON_LIB
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
Checking whether to build com.oracle.graal.python.parser.antlr with GNU Make
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
Result = 0
Finished Compiling org.graalvm.compiler.core.match.processor with javac-daemon(JDK 1.8)
Directory: /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr
env PARSER_PATH=/build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.Ti0Ge1 PARSER_PKG=com.oracle.graal.python.parser.antlr POSTPROCESSOR=/build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm ANTLR_JAR=/nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/ANTLR4_COMPLETE_90aa8308da72ae610207d8f6ca27736921be692a/antlr4-complete.jar MX__SUITEMODEL=sibling \
make MX_VERBOSE=y -j 8 -q
Building com.oracle.graal.python.parser.antlr with GNU Make... [rebuild needed by GNU Make]
Directory: /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr
env PARSER_PATH=/build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.MewsaW PARSER_PKG=com.oracle.graal.python.parser.antlr POSTPROCESSOR=/build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm ANTLR_JAR=/nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/ANTLR4_COMPLETE_90aa8308da72ae610207d8f6ca27736921be692a/antlr4-complete.jar MX__SUITEMODEL=sibling \
make MX_VERBOSE=y -j 8
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/cxa_default_handlers.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/cxa_default_handlers.noopt.bc -MMD -MP -MF deps/cxa_default_handlers.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/cxa_default_handlers.cpp
touch /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3.g4.stamp
/build/jvmci8/bin/java -cp /nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/ANTLR4_COMPLETE_90aa8308da72ae610207d8f6ca27736921be692a/antlr4-complete.jar org.antlr.v4.Tool -visitor -package com.oracle.graal.python.parser.antlr -o /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3.g4
clang++ -c -emit-llvm -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/include -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi -I/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxx -o bin/cxa_handlers.noopt.bc -Xclang -disable-O0-optnone -g -fdebug-prefix-map=/build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode=com.oracle.truffle.llvm.libraries.bitcode -std=c++11 -stdlib=libc++ -DLIBCXXABI_SILENT_TERMINATE -MT bin/cxa_handlers.noopt.bc -MMD -MP -MF deps/cxa_handlers.Td /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode/libcxxabi/cxa_handlers.cpp
tar -czf bin/libsulong-src.tar.gz -C /build/source/sulong/projects/com.oracle.truffle.llvm.libraries.bitcode .
opt -o bin/assert.bc bin/assert.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/string.bc bin/string.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
Result = 0
WARNING:   File "/build/source/vm/mx.vm/suite.py", line 156 in definition of INSTALLER_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/vm/mx.vm/gu' in 'bin/'
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
Finished Compiling org.graalvm.compiler.replacements.processor with javac-daemon(JDK 1.8)
Finished Archiving INSTALLER_GRAALVM_SUPPORT
Result = 0
Finished Compiling org.graalvm.nativeimage with javac-daemon(JDK 1.8)
opt -o bin/fork.bc bin/fork.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/clone.bc bin/clone.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/sulong_dispose_context.bc bin/sulong_dispose_context.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/pthreads.bc bin/pthreads.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
clang-7: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
WARNING:   File "/build/source/truffle/mx.truffle/suite.py", line 1029 in definition of TRUFFLE_NFI_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/truffle/mx.truffle/language-nfi.properties' in 'native-image.properties'
Finished Archiving TRUFFLE_NFI_GRAALVM_SUPPORT
opt -o bin/abort.bc bin/abort.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/qsort.bc bin/qsort.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/memcpy.bc bin/memcpy.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
WARNING:   File "/build/source/vm/mx.vm/suite.py", line 166 in definition of VM_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/vm/3rd_party_licenses_graalvm_ce.txt' in '3rd_party_licenses.txt'
opt -o bin/complex.bc bin/complex.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
env MX_SUBPROCESS_COMMAND_FILE=/build/mx_subprocess_command.95yCnY GRAAL_PYTHONHOME=/build/mxgitcache/graalpython/graalpython MX_HOME=/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin MX_PRIMARY_SUITE_PATH=/build/source/vm MX__SUITEMODEL=sibling \
hg locate -R /build/mxgitcache /build/source/vm/LICENSE_GRAALVM_CE
opt -o bin/clock.bc bin/clock.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/builtin.bc bin/builtin.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/exit.bc bin/exit.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/setjmp.bc bin/setjmp.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/crt0.bc bin/crt0.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/stat.bc bin/stat.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/exec.bc bin/exec.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/cxa_virtual.bc bin/cxa_virtual.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/cxa_exception.bc bin/cxa_exception.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
Archiving WORD_API... [dependencies updated: org.graalvm.word]
opt -o bin/cxa_exception_storage.bc bin/cxa_exception_storage.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
[/build/mxbuild/sdk/dists/jdk1.8/word-api.jar: adding project org.graalvm.word]
opt -o bin/stdlib_exception.bc bin/stdlib_exception.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
Finished Archiving WORD_API
Archiving SULONG_DOC... [/build/mxbuild/sulong/dists/sulong-doc.tar does not exist]
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider/bin...
Compiling org.graalvm.compiler.serviceprovider with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider/bin/org/graalvm/compiler/serviceprovider/BufferUtil.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling Finished Archiving SULONG_DOC
-g -d /build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.serviceprovider/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Archiving ICU4J-DIST... [dependencies updated: icu4j-data]
opt -o bin/stdlib_typeinfo.bc bin/stdlib_typeinfo.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/stdlib_stdexcept.bc bin/stdlib_stdexcept.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/abort_message.bc bin/abort_message.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/stdlib_new_delete.bc bin/stdlib_new_delete.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
Cleaning /build/mxbuild/sdk/src/org.graalvm.polyglot/bin...
Compiling org.graalvm.polyglot with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.options, org.graalvm.collections]
/build/jvmci8/bin/javac -g -d /build/mxbuild/sdk/src/org.graalvm.polyglot/bin -classpath /build/mxbuild/sdk/src/org.graalvm.options/bin:/build/mxbuild/sdk/src/org.graalvm.collections/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.polyglot/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
opt -o bin/cxa_default_handlers.bc bin/cxa_default_handlers.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.api.runtime/bin...
Compiling org.graalvm.compiler.api.runtime with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.api.runtime/bin/org/graalvm/compiler/api/runtime/GraalJVMCICompiler.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.api.runtime/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.api.runtime/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/sdk/src/org.graalvm.polyglot/bin -classpath /build/mxbuild/sdk/src/org.graalvm.options/bin:/build/mxbuild/sdk/src/org.graalvm.collections/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/sdk/src/org.graalvm.polyglot/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.api.runtime/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.api.runtime/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.api.replacements/bin...
Compiling org.graalvm.compiler.api.replacements with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.api.replacements/bin/org/graalvm/compiler/api/replacements/SnippetTemplateCache.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.api.replacements/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.api.replacements/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.api.replacements/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.api.replacements/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
llvm-link -o bin/libsulong.bc bin/assert.bc bin/string.bc bin/fork.bc bin/clone.bc bin/sulong_dispose_context.bc bin/pthreads.bc bin/abort.bc bin/qsort.bc bin/memcpy.bc bin/complex.bc bin/clock.bc bin/builtin.bc bin/exit.bc bin/setjmp.bc bin/crt0.bc bin/stat.bc bin/exec.bc
opt -o bin/private_typeinfo.bc bin/private_typeinfo.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
opt -o bin/cxa_handlers.bc bin/cxa_handlers.noopt.bc -mem2reg -globalopt -simplifycfg -constprop -instcombine -dse -loop-simplify -reassociate -licm -gvn
Result = 0
Finished Compiling org.graalvm.compiler.api.runtime with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.compiler.api.replacements with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.compiler.serviceprovider with javac-daemon(JDK 1.8)
llvm-link -o bin/libsulong++.bc bin/cxa_virtual.bc bin/cxa_exception.bc bin/cxa_exception_storage.bc bin/private_typeinfo.bc bin/stdlib_exception.bc bin/stdlib_typeinfo.bc bin/stdlib_stdexcept.bc bin/abort_message.bc bin/stdlib_new_delete.bc bin/cxa_default_handlers.bc bin/cxa_handlers.bc
rm bin/qsort.noopt.bc bin/clock.noopt.bc bin/pthreads.noopt.bc bin/cxa_virtual.noopt.bc bin/abort_message.noopt.bc bin/memcpy.noopt.bc bin/exit.noopt.bc bin/string.noopt.bc bin/fork.noopt.bc bin/cxa_exception.noopt.bc bin/stdlib_exception.noopt.bc bin/assert.noopt.bc bin/cxa_default_handlers.noopt.bc bin/stdlib_new_delete.noopt.bc bin/setjmp.noopt.bc bin/crt0.noopt.bc bin/cxa_handlers.noopt.bc bin/abort.noopt.bc bin/exec.noopt.bc bin/sulong_dispose_context.noopt.bc bin/clone.noopt.bc bin/stdlib_typeinfo.noopt.bc bin/private_typeinfo.noopt.bc bin/stat.noopt.bc bin/cxa_exception_storage.noopt.bc bin/stdlib_stdexcept.noopt.bc bin/builtin.noopt.bc bin/complex.noopt.bc
Finished Building com.oracle.truffle.llvm.libraries.bitcode with GNU Make
Building com.oracle.svm.native.jvm.posix with Ninja... [dependencies updated: NINJA_SYNTAX]
Process Process-99:
Traceback (most recent call last):
  File "/nix/store/gk0lrrvqz491xn0mgrshzgvazx4rghl2-python-2.7.17/lib/python2.7/multiprocessing/process.py", line 267, in _bootstrap
    self.run()
  File "/nix/store/gk0lrrvqz491xn0mgrshzgvazx4rghl2-python-2.7.17/lib/python2.7/multiprocessing/process.py", line 114, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/internal_mx.py", line 12962, in executeTask
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.bytecode/bin...
Compiling org.graalvm.compiler.bytecode with javac-daemon(JDK 1.8)... [/build/mxbuild/compiler/src/org.graalvm.compiler.bytecode/bin/org/graalvm/compiler/bytecode/BytecodeLookupSwitch.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.bytecode/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.bytecode/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.bytecode/bin -classpath /build/jvmci8/jre/lib/jvmci/jvmci-api.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.bytecode/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
    task.execute()
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/internal_mx.py", line 964, in execute
    self.build()
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/mx_native.py", line 287, in build
    self.subject.generate_manifest(sfc.tmpPath)
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/mx_native.py", line 561, in generate_manifest
    with NinjaManifestGenerator(self, open(path, 'w')) as gen:
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/mx_native.py", line 314, in __init__
    import ninja_syntax
ImportError: No module named ninja_syntax
Result = 0
Finished Archiving VISUALVM_GRAALVM_SUPPORT
Cleaning /build/mxbuild/mx/java/com.oracle.mxtool.junit/bin...
Compiling com.oracle.mxtool.junit with javac-daemon(JDK 1.8)... [/build/mxbuild/mx/java/com.oracle.mxtool.junit/bin/com/oracle/mxtool/junit/MxRunListener.class does not exist]
/build/jvmci8/bin/javac -g -d /build/mxbuild/mx/java/com.oracle.mxtool.junit/bin -classpath /nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/HAMCREST_42a25dc3219429f0e5d060061f71acb49bf010a0/hamcrest.jar:/nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/JUNIT_2973d150c0dc1fefe998f834810d68f278ea58ec/junit.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/mx/java/com.oracle.mxtool.junit/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/mx/java/com.oracle.mxtool.junit/bin -classpath /nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/HAMCREST_42a25dc3219429f0e5d060061f71acb49bf010a0/hamcrest.jar:/nix/store/ckxriwsyy74h80kh0g9s0ijvq2md874z-mx-cache/JUNIT_2973d150c0dc1fefe998f834810d68f278ea58ec/junit.jar -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/mx/java/com.oracle.mxtool.junit/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Finished Compiling org.graalvm.component.installer with javac-daemon(JDK 1.8)
Cleaning /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8/bin...
Compiling org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8 with javac-daemon(JDK 1.8)... [dependencies updated: org.graalvm.compiler.truffle.runtime.serviceprovider]
/build/jvmci8/bin/javac -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Compiling -g -d /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8/bin -classpath /build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider/bin -parameters -proc:none -target 1.8 -source 1.8 @/build/mxbuild/compiler/src/org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8/javafilelist.txt -Xlint:all,-auxiliaryclass,-processing,-path,-options -XDignore.symbol.file -encoding UTF-8 -Xmaxerrs 10000
Result = 0
Finished Compiling org.graalvm.compiler.truffle.runtime.serviceprovider.jdk8 with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.polyglot with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling org.graalvm.compiler.bytecode with javac-daemon(JDK 1.8)
Result = 0
Finished Compiling com.oracle.mxtool.junit with javac-daemon(JDK 1.8)
WARNING:   File "/build/source/vm/mx.vm/suite.py", line 166 in definition of VM_GRAALVM_SUPPORT:
Adding file which is not in the repository: '/build/source/vm/LICENSE_GRAALVM_CE' in 'LICENSE.txt'
Finished Archiving VM_GRAALVM_SUPPORT
Finished Archiving ICU4J-DIST
python /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3BaseVisitor.java
python /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3Listener.java
python /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3BaseListener.java
python /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3Visitor.java
python /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3Parser.java
python /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python.parser.antlr/postprocess.py /build/mxgitcache/graalpython/graalpython/com.oracle.graal.python/src/com/oracle/graal/python/parser/antlr/Python3Lexer.java
Finished Building com.oracle.graal.python.parser.antlr with GNU Make
Building com.oracle.svm.native.jvm.posix with Ninja failed
[Stopped javac-daemon on port 42561 for Java 1.8.0_222 (1.8) from /build/jvmci8]
Shutting down
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/internal_mx.py", line 19400, in <module>
    main()
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/internal_mx.py", line 19381, in main
    retcode = c(command_args)
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/mx_commands.py", line 147, in __call__
    return self.command_function(*args, **kwargs)
  File "/build/source/substratevm/mx.substratevm/mx_substratevm.py", line 1003, in build
    orig_command_build(args, vm)
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/mx_commands.py", line 147, in __call__
    return self.command_function(*args, **kwargs)
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/internal_mx.py", line 12998, in build
    abort('{0} build tasks failed'.format(len(failed)))
  File "/nix/store/d66s8irqvzhkvxajcyahkpjw04waknd0-mx-5.223.0/bin/internal_mx.py", line 12554, in abort
    traceback.print_stack()
1 build tasks failed
builder for '/nix/store/2bxk4xmzik3qx0aw6457wx3054kj2jxc-graal-19.1.1.drv' failed with exit code 1
error: build of '/nix/store/2bxk4xmzik3qx0aw6457wx3054kj2jxc-graal-19.1.1.drv' failed
```
**Additional context**
Add any other context about the problem here.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.3, NixOS, 20.03.git.67bed0c6967 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(jfelice): `"nixpkgs-19.09pre178484.8bc70c937b3"`
 - nixpkgs: `/home/jfelice/src/dotfiles/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- mercurial
- graalvm8
module:
```
cc @Mic92

Also, looking at this, `dulwich` is still propagated by the mercurial package, and that seems to be a library for git file format needed only by hg-git.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76527
