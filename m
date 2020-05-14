From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken 'lsp-plugins' prevents us from building 'pulseeffects' in current master
Date: Thu, 14 May 2020 13:25:11 +0000
Message-ID: <87819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87819
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs `master` @ 5a0b071ff0454708efdfa86dfbedff75ed87b3dd cannot compile `pulseeffects`, because the build of the dependency `lsp-plugins` has recently been broken:

~~~
lv2.cpp:431:43: error: invalid conversion from 'void* (*)(const lsp::_LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*)' {aka 'void* (*)(const lsp::_LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)'} to 'void* (*)(const LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*)' {aka 'void* (*)(const LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)'} [-fpermissive]
  431 |                 d->instantiate          = lv2ui_instantiate;    \
      |                                           ^~~~~~~~~~~~~~~~~
      |                                           |
      |                                           void* (*)(const lsp::_LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*) {aka void* (*)(const lsp::_LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)}
/build/source/include/metadata/modules.h:154:1: note: in expansion of macro 'MOD_PLUGIN'
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87819
