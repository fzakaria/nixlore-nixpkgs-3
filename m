From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita 4.2.2 fails to build
Date: Fri, 26 Jul 2019 15:50:50 +0000
Message-ID: <65420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65420
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to build krita on master (f7579996c71) you get a build error when trying to build the dependency openjpeg-1.5.2.

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout f7579996c71
2. Run `nix-build -A krita`

**Expected behavior**
Package should build without issues.

**Additional context**
```
$ nix-build -A krita
these derivations will be built:
  /nix/store/nr7kcz7s8pqb07wq73a5k9mvxlmp1ic5-openjpeg-1.5.2.drv
  /nix/store/abvpqwrs85scdqjyc9vq421rd4pk8rcp-krita-4.2.2.drv
building '/nix/store/nr7kcz7s8pqb07wq73a5k9mvxlmp1ic5-openjpeg-1.5.2.drv'...
unpacking sources
unpacking source archive /nix/store/cygw5cslk9zv82zb8xn769i3n4agnw1r-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/4xq9pmn298mcx560q0yk3ignr4rwyf0c-openjpeg-1.5.2-dev/include -DCMAKE_INSTALL_LIBDIR=/nix/store/3ifg4ssgvca0q4plxhla17qgj3ww95ia-openjpeg-1.5.2/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/3ifg4ssgvca0q4plxhla17qgj3ww95ia-openjpeg-1.5.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/3ifg4ssgvca0q4plxhla17qgj3ww95ia-openjpeg-1.5.2 -DCMAKE_INSTALL_NAME_DIR=${CMAKE_INSTALL_PREFIX}/lib -DBUILD_SHARED_LIBS=ON -DBUILD_CODEC=ON -DBUILD_MJ2=ON -DBUILD_JPWL=ON -DBUILD_JPIP=OFF -DBUILD_JPIP_SERVER=OFF -DBUILD_VIEWER=OFF -DBUILD_JAVA=OFF -DBUILD_JP3D=ON -DBUILD_THIRDPARTY=OFF -DBUILD_TESTING=ON
-- The C compiler identification is GNU 7.4.0
-- Check for working C compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/gcc
-- Check for working C compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check if the system is big endian
-- Searching 16 bit integer
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of unsigned short
-- Check size of unsigned short - done
-- Using unsigned short
-- Check if the system is big endian - little endian
-- Looking for strings.h
-- Looking for strings.h - found
-- Looking for inttypes.h
-- Looking for inttypes.h - found
-- Looking for memory.h
-- Looking for memory.h - found
-- Looking for stdlib.h
-- Looking for stdlib.h - found
-- Looking for string.h
-- Looking for string.h - found
-- Looking for sys/stat.h
-- Looking for sys/stat.h - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Found ZLIB: /nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11/lib/libz.so (found version "1.2.11")
-- Your system seems to have a Z lib available, we will use it to generate PNG lib
-- Found PNG: /nix/store/gynahyv6v4jnnwxlc1xbsj4scg7pk2mq-libpng-apng-1.6.37/lib/libpng.so (found version "1.6.37")
-- Your system seems to have a PNG lib available, we will use it
-- Found TIFF: /nix/store/4c23qpdxkmblaa9yj91lv8sgvzbyrskn-libtiff-4.0.10/lib/libtiff.so (found version "4.0.10")
-- Your system seems to have a TIFF lib available, we will use it
-- Found LCMS2: /nix/store/dpm5gccfffmd8sjn57wx7mmg24sldczc-lcms2-2.9/lib/liblcms2.so
-- Your system seems to have a LCMS2 lib available, we will use it
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_JP3D
    BUILD_JPIP_SERVER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_LIBDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j8 -l8 SHELL=/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash
Scanning dependencies of target compare_dump_files
Scanning dependencies of target t1_generate_luts
[  0%] Building C object libopenjpeg/CMakeFiles/t1_generate_luts.dir/t1_generate_luts.c.o
[  0%] Building C object tests/CMakeFiles/compare_dump_files.dir/compare_dump_files.c.o
Scanning dependencies of target openjpeg
Scanning dependencies of target mj2_to_frames
Scanning dependencies of target frames_to_mj2
Scanning dependencies of target wrap_j2k_in_mj2
Scanning dependencies of target extract_j2k_from_mj2
Scanning dependencies of target openjpeg_JPWL
[  0%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/bio.c.o
[  0%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/mj2_to_frames.c.o
[  0%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/frames_to_mj2.c.o
[  1%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/extract_j2k_from_mj2.c.o
[  2%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/crc.c.o
[  2%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/wrap_j2k_in_mj2.c.o
/build/source/applications/mj2/extract_j2k_from_mj2.c: In function 'main':
/build/source/applications/mj2/extract_j2k_from_mj2.c:95:5: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
     fread(buf, 1, 24, mj2file);
     ^~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/extract_j2k_from_mj2.c:166:5: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
     fread(frame_codestream,sample->sample_size-8,1, mj2file);
     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2_to_frames.c: In function 'main':
/build/source/applications/mj2/mj2_to_frames.c:210:5: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
     fread(frame_codestream, sample->sample_size-8, 1, infile);
     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[  2%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/jpwl.c.o
/build/source/applications/mj2/wrap_j2k_in_mj2.c: In function 'main':
/build/source/applications/mj2/wrap_j2k_in_mj2.c:393:5: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
     fread(frame_codestream+8,sample->sample_size-8,1,j2kfile);
     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/wrap_j2k_in_mj2.c: In function 'test_image':
/build/source/applications/mj2/wrap_j2k_in_mj2.c:71:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(src, 1, src_len, reader);
  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/wrap_j2k_in_mj2.c: In function 'read_siz_marker':
/build/source/applications/mj2/wrap_j2k_in_mj2.c:171:5: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
     fread(&buf,1,1, file);
     ^~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/wrap_j2k_in_mj2.c:173:7: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
       fread(&buf,1,1, file);
       ^~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/wrap_j2k_in_mj2.c:177:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(buf2,2,1,file);  /* Lsiz                */
   ^~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/wrap_j2k_in_mj2.c:181:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(siz_buffer,len, 1, file);
   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[  3%] Building C object tests/CMakeFiles/compare_dump_files.dir/__/applications/common/opj_getopt.c.o
[  3%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/bio.c.o
[  4%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/cio.c.o
[  5%] Linking C executable ../bin/t1_generate_luts
[  6%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/common/opj_getopt.c.o
[  7%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/bio.c.o
[  7%] Linking C executable ../bin/compare_dump_files
[  7%] Built target t1_generate_luts
[  8%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/common/opj_getopt.c.o
[  8%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/cio.c.o
[  8%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/bio.c.o
[  8%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/dwt.c.o
[  8%] Built target compare_dump_files
Scanning dependencies of target compareRAWimages
[  8%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/bio.c.o
[  9%] Building C object tests/CMakeFiles/compareRAWimages.dir/compareRAWimages.c.o
[  9%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/cio.c.o
[  9%] Building C object tests/CMakeFiles/compareRAWimages.dir/__/applications/common/opj_getopt.c.o
[ 10%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/dwt.c.o
[ 11%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/cio.c.o
[ 12%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/cio.c.o
[ 12%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/dwt.c.o
[ 12%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/dwt.c.o
[ 13%] Linking C executable ../bin/compareRAWimages
[ 13%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/dwt.c.o
[ 14%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/jpwl_lib.c.o
[ 15%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/event.c.o
/build/source/libopenjpeg/jpwl/jpwl_lib.c: In function 'jpwl_correct':
/build/source/libopenjpeg/jpwl/jpwl_lib.c:680:21: warning: format '%lld' expects argument of type 'long long int', but argument 2 has type 'int' [-Wformat=]
   printf("Marker@%lld: %X\n", cio_tell(cio) - 2, id);
                  ~~~^         ~~~~~~~~~~~~~~~~~
                  %d
[ 15%] Built target compareRAWimages
[ 15%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/image.c.o
[ 16%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/j2k.c.o
[ 16%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/j2k_lib.c.o
[ 17%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/jp2.c.o
[ 18%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/event.c.o
[ 18%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/image.c.o
[ 18%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/event.c.o
[ 18%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/rs.c.o
[ 19%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/image.c.o
[ 20%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/j2k.c.o
[ 20%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/jpt.c.o
[ 21%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/event.c.o
[ 22%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/event.c.o
[ 23%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/mct.c.o
[ 23%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/j2k.c.o
[ 23%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/image.c.o
[ 23%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/mqc.c.o
[ 23%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/image.c.o
[ 24%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/bio.c.o
[ 25%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/j2k.c.o
[ 26%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/j2k.c.o
[ 27%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/openjpeg.c.o
[ 27%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/cio.c.o
[ 27%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/pi.c.o
[ 28%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/raw.c.o
[ 29%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/dwt.c.o
[ 29%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/t1.c.o
[ 30%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/t2.c.o
[ 30%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/tcd.c.o
[ 30%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/j2k_lib.c.o
[ 31%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/tgt.c.o
[ 32%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/j2k_lib.c.o
[ 33%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/jp2.c.o
[ 33%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/event.c.o
[ 33%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/jp2.c.o
[ 33%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/cidx_manager.c.o
[ 34%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/image.c.o
[ 34%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/j2k_lib.c.o
[ 34%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/j2k_lib.c.o
[ 34%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/phix_manager.c.o
[ 34%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/j2k.c.o
[ 35%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/jp2.c.o
[ 36%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/jp2.c.o
[ 36%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/jpt.c.o
[ 37%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/ppix_manager.c.o
[ 38%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/jpt.c.o
[ 39%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/mct.c.o
[ 39%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/thix_manager.c.o
[ 39%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/mct.c.o
[ 40%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/mqc.c.o
[ 40%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/jpt.c.o
[ 40%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/jpt.c.o
[ 40%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/mqc.c.o
[ 41%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/__/__/libopenjpeg/tpix_manager.c.o
[ 42%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/mct.c.o
[ 43%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/mct.c.o
[ 43%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/openjpeg.c.o
[ 43%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/mj2.c.o
[ 44%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/pi.c.o
[ 45%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/openjpeg.c.o
[ 46%] Building C object applications/mj2/CMakeFiles/frames_to_mj2.dir/mj2_convert.c.o
/build/source/applications/mj2/mj2.c: In function 'mj2_read_struct':
/build/source/applications/mj2/mj2.c:2624:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,300,1, file);
   ^~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2.c:2643:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,30,1,file);
   ^~~~~~~~~~~~~~~~~~~~
[ 46%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/raw.c.o
[ 46%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/mqc.c.o
[ 46%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/mqc.c.o
/build/source/applications/mj2/mj2_convert.c: In function 'yuvtoimage':
/build/source/applications/mj2/mj2_convert.c:154:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2_convert.c:159:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
[ 46%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/pi.c.o
[ 47%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/t1.c.o
[ 47%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/t2.c.o
[ 48%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/openjpeg.c.o
[ 49%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/openjpeg.c.o
[ 49%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/pi.c.o
[ 49%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/pi.c.o
[ 50%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/j2k_lib.c.o
[ 51%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/tcd.c.o
[ 51%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/jp2.c.o
[ 51%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/tgt.c.o
[ 52%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/raw.c.o
[ 52%] Linking C executable ../../bin/frames_to_mj2
[ 52%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/t1.c.o
[ 53%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/cidx_manager.c.o
[ 53%] Built target frames_to_mj2
[ 53%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/phix_manager.c.o
[ 54%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/ppix_manager.c.o
[ 55%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/jpt.c.o
[ 56%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/raw.c.o
[ 57%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/raw.c.o
[ 57%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/t2.c.o
[ 57%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/t1.c.o
[ 57%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/mct.c.o
[ 57%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/t1.c.o
[ 57%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/thix_manager.c.o
[ 58%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/__/__/libopenjpeg/tpix_manager.c.o
[ 58%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/mqc.c.o
[ 58%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/mj2.c.o
[ 58%] Building C object applications/mj2/CMakeFiles/extract_j2k_from_mj2.dir/mj2_convert.c.o
[ 59%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/openjpeg.c.o
/build/source/applications/mj2/mj2_convert.c: In function 'yuvtoimage':
/build/source/applications/mj2/mj2_convert.c:154:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2_convert.c:159:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2.c: In function 'mj2_read_struct':
/build/source/applications/mj2/mj2.c:2624:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,300,1, file);
   ^~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2.c:2643:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,30,1,file);
   ^~~~~~~~~~~~~~~~~~~~
[ 59%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/pi.c.o
[ 60%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/raw.c.o
[ 60%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/t1.c.o
[ 61%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/t2.c.o
[ 61%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/tcd.c.o
[ 62%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/tgt.c.o
[ 62%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/cidx_manager.c.o
[ 63%] Linking C executable ../../bin/extract_j2k_from_mj2
[ 64%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/phix_manager.c.o
[ 64%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/ppix_manager.c.o
[ 64%] Built target extract_j2k_from_mj2
[ 65%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/thix_manager.c.o
[ 66%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/tcd.c.o
[ 66%] Building C object libopenjpeg/jpwl/CMakeFiles/openjpeg_JPWL.dir/__/tpix_manager.c.o
[ 66%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/tgt.c.o
[ 67%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/cidx_manager.c.o
[ 67%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/phix_manager.c.o
[ 68%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/ppix_manager.c.o
[ 68%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/thix_manager.c.o
[ 69%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/t2.c.o
[ 70%] Building C object libopenjpeg/CMakeFiles/openjpeg.dir/tpix_manager.c.o
[ 71%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/t2.c.o
[ 71%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/tcd.c.o
[ 72%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/tgt.c.o
[ 72%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/cidx_manager.c.o
[ 73%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/phix_manager.c.o
[ 73%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/ppix_manager.c.o
[ 74%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/thix_manager.c.o
[ 74%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/__/__/libopenjpeg/tpix_manager.c.o
[ 75%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/mj2.c.o
[ 75%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/tcd.c.o
[ 75%] Building C object applications/mj2/CMakeFiles/wrap_j2k_in_mj2.dir/mj2_convert.c.o
[ 76%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/tgt.c.o
/build/source/applications/mj2/mj2.c: In function 'mj2_read_struct':
/build/source/applications/mj2/mj2.c:2624:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,300,1, file);
   ^~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2.c:2643:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,30,1,file);
   ^~~~~~~~~~~~~~~~~~~~
[ 76%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/cidx_manager.c.o
[ 77%] Linking C shared library ../../bin/libopenjpeg_JPWL.so
/build/source/applications/mj2/mj2_convert.c: In function 'yuvtoimage':
/build/source/applications/mj2/mj2_convert.c:154:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2_convert.c:159:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
[ 77%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/phix_manager.c.o
[ 77%] Linking C shared library ../bin/libopenjpeg.so
[ 78%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/ppix_manager.c.o
[ 78%] Built target openjpeg_JPWL
[ 78%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/thix_manager.c.o
[ 79%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/__/libopenjpeg/tpix_manager.c.o
[ 79%] Built target openjpeg
[ 79%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/mj2.c.o
Scanning dependencies of target JPWL_image_to_j2k
[ 79%] Building C object applications/codec/CMakeFiles/JPWL_image_to_j2k.dir/image_to_j2k.c.o
Scanning dependencies of target image_to_j2k
Scanning dependencies of target j2k_dump
[ 80%] Building C object applications/codec/CMakeFiles/image_to_j2k.dir/image_to_j2k.c.o
[ 80%] Building C object applications/codec/CMakeFiles/image_to_j2k.dir/convert.c.o
[ 81%] Building C object applications/codec/CMakeFiles/j2k_dump.dir/j2k_dump.c.o
/build/source/applications/mj2/mj2.c: In function 'mj2_read_struct':
/build/source/applications/mj2/mj2.c:2624:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,300,1, file);
   ^~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2.c:2643:3: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
   fread(src,30,1,file);
   ^~~~~~~~~~~~~~~~~~~~
[ 82%] Building C object applications/codec/CMakeFiles/image_to_j2k.dir/index.c.o
[ 82%] Building C object applications/codec/CMakeFiles/j2k_dump.dir/convert.c.o
[ 83%] Linking C executable ../../bin/wrap_j2k_in_mj2
[ 83%] Built target wrap_j2k_in_mj2
Scanning dependencies of target JPWL_j2k_to_image
[ 84%] Building C object applications/codec/CMakeFiles/JPWL_j2k_to_image.dir/j2k_to_image.c.o
[ 85%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/mj2_convert.c.o
[ 85%] Building C object applications/codec/CMakeFiles/image_to_j2k.dir/__/common/color.c.o
/build/source/applications/mj2/mj2_convert.c: In function 'yuvtoimage':
/build/source/applications/mj2/mj2_convert.c:154:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/applications/mj2/mj2_convert.c:159:2: warning: ignoring return value of 'fread', declared with attribute warn_unused_result [-Wunused-result]
  fread(&uc, 1, 1, yuvfile);
  ^~~~~~~~~~~~~~~~~~~~~~~~~
[ 85%] Building C object applications/codec/CMakeFiles/JPWL_image_to_j2k.dir/convert.c.o
[ 86%] Building C object applications/codec/CMakeFiles/image_to_j2k.dir/__/common/opj_getopt.c.o
[ 86%] Building C object applications/mj2/CMakeFiles/mj2_to_frames.dir/__/common/color.c.o
[ 87%] Building C object applications/codec/CMakeFiles/JPWL_image_to_j2k.dir/index.c.o
[ 87%] Building C object applications/codec/CMakeFiles/JPWL_j2k_to_image.dir/convert.c.o
[ 87%] Building C object applications/codec/CMakeFiles/JPWL_image_to_j2k.dir/__/common/color.c.o
[ 88%] Building C object applications/codec/CMakeFiles/JPWL_j2k_to_image.dir/index.c.o
[ 89%] Linking C executable ../../bin/mj2_to_frames
[ 90%] Building C object applications/codec/CMakeFiles/JPWL_image_to_j2k.dir/__/common/opj_getopt.c.o
[ 90%] Built target mj2_to_frames
Scanning dependencies of target comparePGXimages
[ 91%] Building C object tests/CMakeFiles/comparePGXimages.dir/comparePGXimages.c.o
[ 91%] Building C object tests/CMakeFiles/comparePGXimages.dir/__/applications/codec/convert.c.o
[ 92%] Building C object tests/CMakeFiles/comparePGXimages.dir/__/applications/common/opj_getopt.c.o
[ 92%] Building C object applications/codec/CMakeFiles/JPWL_j2k_to_image.dir/__/common/color.c.o
[ 93%] Building C object applications/codec/CMakeFiles/JPWL_j2k_to_image.dir/__/common/opj_getopt.c.o
[ 93%] Linking C executable ../../bin/image_to_j2k
Scanning dependencies of target testempty2
[ 93%] Building C object tests/unit/CMakeFiles/testempty2.dir/testempty2.c.o
Scanning dependencies of target testempty1
[ 93%] Building C object tests/unit/CMakeFiles/testempty1.dir/testempty1.c.o
[ 93%] Built target image_to_j2k
Scanning dependencies of target j2k_to_image
[ 94%] Linking C executable ../../bin/testempty2
[ 95%] Building C object applications/codec/CMakeFiles/j2k_to_image.dir/j2k_to_image.c.o
[ 96%] Linking C executable ../../bin/testempty1
[ 97%] Building C object applications/codec/CMakeFiles/j2k_dump.dir/index.c.o
[ 97%] Building C object applications/codec/CMakeFiles/j2k_dump.dir/__/common/color.c.o
[ 97%] Built target testempty2
[ 97%] Built target testempty1
[ 98%] Building C object applications/codec/CMakeFiles/j2k_dump.dir/__/common/opj_getopt.c.o
[ 98%] Building C object applications/codec/CMakeFiles/j2k_to_image.dir/convert.c.o
[ 99%] Building C object applications/codec/CMakeFiles/j2k_to_image.dir/index.c.o
[ 99%] Building C object applications/codec/CMakeFiles/j2k_to_image.dir/__/common/color.c.o
[ 99%] Building C object applications/codec/CMakeFiles/j2k_to_image.dir/__/common/opj_getopt.c.o
[ 99%] Linking C executable ../../bin/JPWL_image_to_j2k
[ 99%] Linking C executable ../../bin/j2k_dump
[ 99%] Built target JPWL_image_to_j2k
[ 99%] Linking C executable ../../bin/JPWL_j2k_to_image
[ 99%] Built target j2k_dump
[ 99%] Built target JPWL_j2k_to_image
[ 99%] Linking C executable ../bin/comparePGXimages
[ 99%] Built target comparePGXimages
[100%] Linking C executable ../../bin/j2k_to_image
[100%] Built target j2k_to_image
running tests
substitute(): ERROR: file '../tools/ctest_scripts/travis-ci.cmake' does not exist
builder for '/nix/store/nr7kcz7s8pqb07wq73a5k9mvxlmp1ic5-openjpeg-1.5.2.drv' failed with exit code 1
cannot build derivation '/nix/store/abvpqwrs85scdqjyc9vq421rd4pk8rcp-krita-4.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/abvpqwrs85scdqjyc9vq421rd4pk8rcp-krita-4.2.2.drv' failed
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.2, NixOS, 19.09.git.7a856366441 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.1574.135a7f9604c, nixpkgs-19.03pre160749.3a393eecafb"`
 - channels(terje): `"nixos-19.09pre182743.7815c86c104, nixpkgs-19.09pre182717.b58ada326aa"`
 - nixpkgs: `/home/terje/.nix-defexpr/channels/nixpkgs`

Any ideas @abbradar ? I see if I try to build openjpeg by itself it builds a later version which doesn't have issues, but I am not sure if it will work with Krita.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65420
