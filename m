From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unvanquished-0.13.1 doesn't build
Date: Thu, 10 Sep 2015 21:37:51 +0000
Message-ID: <9781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the build message:
```
installing ‘unvanquished-0.13.1’
these derivations will be built:
  /nix/store/79li5d5gibyhydvq6kvgrx2vb4s955wq-unvanquished-0.13.1.drv
building path(s) ‘/nix/store/69sqvli3lwbvjdp0z1drvzqm2ygbql4m-unvanquished-0.13.1’
unpacking sources
unpacking source archive /nix/store/z2q7p3gc733iq0rwlyfa6dmmjin1psqa-v0.13.1.tar.gz
source root is Unvanquished-0.13.1
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_NAME_DIR=/nix/store/69sqvli3lwbvjdp0z1drvzqm2ygbql4m-unvanquished-0.13.1/opt/lib -DCMAKE_INSTALL_PREFIX=/nix/store/69sqvli3lwbvjdp0z1drvzqm2ygbql4m-unvanquished-0.13.1/opt  
-- The C compiler identification is GNU 4.9.3
-- The CXX compiler identification is GNU 4.9.3
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/748qwsznn15h4jppkwji5mn9c34caiik-gcc-wrapper-4.9.3/bin/gcc
-- Check for working C compiler: /nix/store/748qwsznn15h4jppkwji5mn9c34caiik-gcc-wrapper-4.9.3/bin/gcc
-- Check for working C compiler: /nix/store/748qwsznn15h4jppkwji5mn9c34caiik-gcc-wrapper-4.9.3/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/748qwsznn15h4jppkwji5mn9c34caiik-gcc-wrapper-4.9.3/bin/g++
-- Check for working CXX compiler: /nix/store/748qwsznn15h4jppkwji5mn9c34caiik-gcc-wrapper-4.9.3/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using C flag -Wformat=2
-- Using C++ flag -Wformat=2
-- Using C flag -Wno-format-zero-length
-- Using C flag -Wformat-security
-- Using C++ flag -Wformat-security
-- Using C flag -Wstrict-aliasing=2
-- Using C++ flag -Wstrict-aliasing=2
-- Using C flag -Wmissing-format-attribute
-- Using C++ flag -Wmissing-format-attribute
-- Using C flag -Wmissing-noreturn
-- Using C++ flag -Wmissing-noreturn
-- Using C flag -Wimplicit-function-declaration
-- Using C flag -Werror=implicit-function-declaration
-- Using C++ flag -Werror=implicit-function-declaration
-- Using C flag -Wformat-security
-- Using C++ flag -Wformat-security
-- Using C flag -Werror=format-security
-- Using C++ flag -Werror=format-security
-- Using C flag -Wdeclaration-after-statement
-- Using C flag -Werror=declaration-after-statement
-- Using C flag -fstack-protector
-- Using C++ flag -fstack-protector
-- Using linker flag -Wl,--as-needed
-- Using linker flag -Wl,-z,defs
-- Using linker flag -fstack-protector --param=ssp-buffer-size=4
-- Using linker flag -Wl,-z,relro,-z,now
CMake Warning (dev) at src/tools/lcc/CMakeLists.txt:8 (get_target_property):
  Policy CMP0026 is not set: Disallow use of the LOCATION target property.
  Run "cmake --help-policy CMP0026" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The LOCATION property should not be read from target "lburg".  Use the
  target name directly with add_custom_command, or use the generator
  expression $<TARGET_FILE>, as appropriate.

This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMakeLists.txt:1259 (get_target_property):
  Policy CMP0026 is not set: Disallow use of the LOCATION target property.
  Run "cmake --help-policy CMP0026" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The LOCATION property should not be read from target "renderer".  Use the
  target name directly with add_custom_command, or use the generator
  expression $<TARGET_FILE>, as appropriate.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenGL: /nix/store/d8iwgzm4llcf0fj4yv9s777c26c0xqxh-mesa-10.6.5/lib/libGL.so  
-- Looking for include file pthread.h
-- Looking for include file pthread.h - found
-- Looking for pthread_create
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE  
-- Found SDL: /nix/store/wcx31bdkq2x3xwk9cxgsl9lwcw16mym3-SDL-1.2.15/lib/libSDLmain.a;/nix/store/wcx31bdkq2x3xwk9cxgsl9lwcw16mym3-SDL-1.2.15/lib/libSDL.so;-lpthread (found version "1.2.15") 
-- Found JPEG: /nix/store/pfgx11m6kr910i2xrs3679faz3v67plf-libjpeg-turbo-1.4.1/lib/libjpeg.so  
-- Found ZLIB: /nix/store/alsvwzkiw4b7ip38l4nlfjijdvg3fvzn-zlib-1.2.8/lib/libz.so (found version "1.2.8") 
-- Found PNG: /nix/store/kxrznj68yq3ph6m2wc1vbxh4qw6ql2f2-libpng-apng-1.6.18/lib/libpng.so (found version "1.6.18") 
-- Found Freetype: /nix/store/qg7234blvwwm3yn0kwhi6svlin59d32q-freetype-2.5.4/lib/libfreetype.so (found version "2.5.4") 
-- Found GLEW: /nix/store/c6xzl41hgyknsnb1wdaafld7j19qilpm-glew-1.11.0/lib/libGLEW.so  
-- Found WebP: /nix/store/d4da94bab2cpxdsif3ph5wmpg7lcmy30-libwebp-0.4.3/lib/libwebp.so  
-- Performing Test _WEBP_COMPILATION_TEST
-- Performing Test _WEBP_COMPILATION_TEST - Success
CMake Warning (dev) at CMakeLists.txt:1296 (get_target_property):
  Policy CMP0026 is not set: Disallow use of the LOCATION target property.
  Run "cmake --help-policy CMP0026" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The LOCATION property should not be read from target "rendererGL".  Use the
  target name directly with add_custom_command, or use the generator
  expression $<TARGET_FILE>, as appropriate.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found CursesW: /nix/store/icxqdhfglcdf9p58vv78wplnbzxq6g4d-ncurses-5.9/lib/libncursesw.so  
CMake Warning (dev) at CMakeLists.txt:1366 (get_target_property):
  Policy CMP0026 is not set: Disallow use of the LOCATION target property.
  Run "cmake --help-policy CMP0026" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The LOCATION property should not be read from target "client".  Use the
  target name directly with add_custom_command, or use the generator
  expression $<TARGET_FILE>, as appropriate.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found GMP: /nix/store/84bj0jv0483sdz5zhq2a13kf99slrskh-gmp-5.1.3/lib/libgmp.so
-- Found CURL: /nix/store/fwh3ygh58ds40kbd9jiyp4rcrvi0zw9n-curl-7.43.0/lib/libcurl.so (found version "7.43.0") 
-- Found Nettle: /nix/store/yq1qx69i58fc8d14slmci8a2h8vc7cyj-nettle-3.1.1/lib/libnettle.so  
-- Found OpenAL: /nix/store/si2s9whilc8sq8ddfqwg0wsnnscsp1bi-openal-soft-1.16.0/lib/libopenal.so  
-- Found Speex: /nix/store/7gfhbwha4i7irrwk6zmfinji4gkbkh3q-speex-1.2rc2/lib/libspeex.so  
-- Found Ogg: /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so  
-- Found Vorbis: /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so  
-- Found Theora: /nix/store/cq4p5xxgy59fmhll3jp07xwilrzssqxw-libtheora-1.1.1/lib/libtheora.so  
CMake Warning (dev) at CMakeLists.txt:1517 (get_target_property):
  Policy CMP0026 is not set: Disallow use of the LOCATION target property.
  Run "cmake --help-policy CMP0026" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  The LOCATION property should not be read from target "server".  Use the
  target name directly with add_custom_command, or use the generator
  expression $<TARGET_FILE>, as appropriate.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done
-- Generating done
-- Build files have been written to: /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/build
building
make flags: SHELL=/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash    
Scanning dependencies of target glcpp-library
[  1%] Building C object src/libs/glsl-optimizer/CMakeFiles/glcpp-library.dir/src/glsl/glcpp/glcpp-lex.c.o
[  1%] Building C object src/libs/glsl-optimizer/CMakeFiles/glcpp-library.dir/src/glsl/glcpp/glcpp-parse.c.o
[  1%] Building C object src/libs/glsl-optimizer/CMakeFiles/glcpp-library.dir/src/glsl/glcpp/pp.c.o
[  1%] Linking C static library libglcpp-library.a
[  1%] Built target glcpp-library
Scanning dependencies of target mesa
[  2%] Building C object src/libs/glsl-optimizer/CMakeFiles/mesa.dir/src/mesa/program/hash_table.c.o
[  2%] Building C object src/libs/glsl-optimizer/CMakeFiles/mesa.dir/src/mesa/program/symbol_table.c.o
[  2%] Linking C static library libmesa.a
[  2%] Built target mesa
Scanning dependencies of target glsl_optimizer
[  2%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ast_expr.cpp.o
[  3%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ast_function.cpp.o
[  3%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ast_to_hir.cpp.o
[  3%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ast_type.cpp.o
[  3%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/builtin_function.cpp.o
[  3%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/builtin_stubs.cpp.o
[  4%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/builtin_variables.cpp.o
[  4%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/glsl_lexer.cpp.o
[  4%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/glsl_optimizer.cpp.o
[  4%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/glsl_parser.cpp.o
[  4%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/glsl_parser_extras.cpp.o
[  4%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/glsl_symbol_table.cpp.o
[  5%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/glsl_types.cpp.o
[  5%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/hir_field_selection.cpp.o
[  5%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_basic_block.cpp.o
[  5%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_builder.cpp.o
[  5%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_clone.cpp.o
[  6%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_constant_expression.cpp.o
[  6%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir.cpp.o
[  6%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_expression_flattening.cpp.o
[  6%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_function_can_inline.cpp.o
[  6%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_function.cpp.o
[  7%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_function_detect_recursion.cpp.o
[  7%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_hierarchical_visitor.cpp.o
[  7%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_hv_accept.cpp.o
[  7%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_import_prototypes.cpp.o
[  7%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_print_glsl_visitor.cpp.o
[  8%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_print_visitor.cpp.o
[  8%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_reader.cpp.o
[  8%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_rvalue_visitor.cpp.o
[  8%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_set_program_inouts.cpp.o
[  8%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_unused_structs.cpp.o
[  9%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_validate.cpp.o
[  9%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ir_variable_refcount.cpp.o
[  9%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/linker.cpp.o
[  9%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/link_functions.cpp.o
[  9%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/link_uniform_initializers.cpp.o
[ 10%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/link_uniforms.cpp.o
[ 10%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/loop_analysis.cpp.o
[ 10%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/loop_controls.cpp.o
[ 10%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/loop_unroll.cpp.o
[ 10%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_clip_distance.cpp.o
[ 11%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_discard.cpp.o
[ 11%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_discard_flow.cpp.o
[ 11%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_if_to_cond_assign.cpp.o
[ 11%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_instructions.cpp.o
[ 11%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_jumps.cpp.o
[ 11%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_mat_op_to_vec.cpp.o
[ 12%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_noise.cpp.o
[ 12%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_output_reads.cpp.o
[ 12%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_ubo_reference.cpp.o
[ 12%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_variable_index_to_cond_assign.cpp.o
[ 12%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_vec_index_to_cond_assign.cpp.o
[ 13%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_vec_index_to_swizzle.cpp.o
[ 13%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/lower_vector.cpp.o
[ 13%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/main.cpp.o
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/main.cpp: In function 'void usage_fail(const char*)':
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/main.cpp:132:29: warning: format not a string literal, argument types not checked [-Wformat-nonliteral]
    printf(header, name, name);
                             ^
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/main.cpp:125:1: warning: function might be candidate for attribute 'noreturn' [-Wsuggest-attribute=noreturn]
 usage_fail(const char *name)
 ^
[ 13%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_algebraic.cpp.o
[ 13%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_array_splitting.cpp.o
[ 14%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_constant_folding.cpp.o
[ 14%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_constant_propagation.cpp.o
[ 14%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_constant_variable.cpp.o
[ 14%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_copy_propagation.cpp.o
[ 14%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_copy_propagation_elements.cpp.o
[ 15%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_dead_code.cpp.o
[ 15%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_dead_code_local.cpp.o
[ 15%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_dead_functions.cpp.o
[ 15%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_function_inlining.cpp.o
[ 15%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_if_simplification.cpp.o
[ 16%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_noop_swizzle.cpp.o
[ 16%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_redundant_jumps.cpp.o
[ 16%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_structure_splitting.cpp.o
[ 16%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_swizzle_swizzle.cpp.o
[ 16%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/opt_tree_grafting.cpp.o
[ 17%] Building C object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/ralloc.c.o
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c: In function 'printf_length':
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c:413:4: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
    size = vsnprintf(&junk, 1, fmt, args);
    ^
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c:413:4: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c: In function 'ralloc_vasprintf':
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c:429:7: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
       vsnprintf(ptr, size, fmt, args);
       ^
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c:429:7: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c: In function 'ralloc_vasprintf_rewrite_tail':
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c:486:4: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
    vsnprintf(ptr + *start, new_length + 1, fmt, args);
    ^
/tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/libs/glsl-optimizer/src/glsl/ralloc.c:486:4: warning: function might be possible candidate for 'gnu_printf' format attribute [-Wsuggest-attribute=format]
[ 17%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/s_expression.cpp.o
[ 17%] Building CXX object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/standalone_scaffolding.cpp.o
[ 17%] Building C object src/libs/glsl-optimizer/CMakeFiles/glsl_optimizer.dir/src/glsl/strtod.c.o
[ 17%] Linking CXX static library libglsl_optimizer.a
[ 17%] Built target glsl_optimizer
Scanning dependencies of target rendererGL
[ 17%] Building C object CMakeFiles/rendererGL.dir/src/engine/qcommon/q_shared.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/qcommon/q_shared.c:36:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 17%] Building C object CMakeFiles/rendererGL.dir/src/engine/qcommon/q_math.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/qcommon/q_math.c:47:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 17%] Building CXX object CMakeFiles/rendererGL.dir/src/libs/openexr/half.cpp.o
[ 17%] Building CXX object CMakeFiles/rendererGL.dir/src/engine/rendererGL/gl_shader.cpp.o
[ 18%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_animation_mdm.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_animation_mdm.c:35:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 18%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_animation.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_animation.c:24:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 18%] Building CXX object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_backend.cpp.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_backend.cpp:25:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 18%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_bsp.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_bsp.c:25:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 18%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_cmds.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_cmds.c:24:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 19%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_curve.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_curve.c:24:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 19%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_decals.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_decals.c:38:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 19%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_fbo.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_fbo.c:24:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 19%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_flares.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_flares.c:24:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 19%] Building C object CMakeFiles/rendererGL.dir/src/engine/rendererGL/tr_fog.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/rendererGL/tr_fog.c:37:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
[ 20%] Building C object CMakeFiles/rendererGL.dir/src/engine/renderer/tr_font.c.o
In file included from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/assert.h:35:0,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/renderer/../rendererGL/../qcommon/q_shared.h:185,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/renderer/../rendererGL/tr_local.h:31,
                 from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/renderer/tr_font.c:81:
/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/include/features.h:148:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
 # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
   ^
In file included from /tmp/nix-build-unvanquished-0.13.1.drv-0/Unvanquished-0.13.1/src/engine/renderer/tr_font.c:89:0:
/nix/store/qg7234blvwwm3yn0kwhi6svlin59d32q-freetype-2.5.4/include/fterrdef.h:34:3: error: expected ',' or '}' before '(' token
   FT_NOERRORDEF_( Ok,                                        0x00,
   ^
CMakeFiles/rendererGL.dir/build.make:398: recipe for target 'CMakeFiles/rendererGL.dir/src/engine/renderer/tr_font.c.o' failed
make[2]: *** [CMakeFiles/rendererGL.dir/src/engine/renderer/tr_font.c.o] Error 1
CMakeFiles/Makefile2:411: recipe for target 'CMakeFiles/rendererGL.dir/all' failed
make[1]: *** [CMakeFiles/rendererGL.dir/all] Error 2
Makefile:149: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/79li5d5gibyhydvq6kvgrx2vb4s955wq-unvanquished-0.13.1.drv’ failed with exit code 2
error: build of ‘/nix/store/79li5d5gibyhydvq6kvgrx2vb4s955wq-unvanquished-0.13.1.drv’ failed
```
@astsmtl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9781
